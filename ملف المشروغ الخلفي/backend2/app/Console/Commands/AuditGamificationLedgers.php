<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class AuditGamificationLedgers extends Command
{
    protected $signature = 'gamification:audit-ledgers';

    protected $description = 'Read-only audit of gamification wallet balances and ledgers';

    public function handle(): int
    {
        $this->info('========== GAMIFICATION LEDGER AUDIT ==========');
        $this->warn('READ ONLY: No database records will be modified.');

        $checks = [
            [
                'label' => 'XP',
                'wallet' => 'gamification_xp_wallets',
                'transactions' => 'gamification_xp_transactions',
            ],
            [
                'label' => 'COIN',
                'wallet' => 'gamification_coin_wallets',
                'transactions' => 'gamification_coin_transactions',
            ],
        ];

        $hasIssues = false;

        foreach ($checks as $check) {
            $this->newLine();
            $this->info('--- ' . $check['label'] . ' ---');

            $walletTable = $check['wallet'];
            $transactionTable = $check['transactions'];

            if (
                !Schema::hasTable($walletTable) ||
                !Schema::hasTable($transactionTable)
            ) {
                $this->error('Required wallet or transaction table is missing.');
                $hasIssues = true;
                continue;
            }

            $walletColumns = Schema::getColumnListing($walletTable);
            $transactionColumns = Schema::getColumnListing($transactionTable);

            $balanceColumn = null;

            foreach (['balance', 'current_balance', 'total_balance'] as $candidate) {
                if (in_array($candidate, $walletColumns, true)) {
                    $balanceColumn = $candidate;
                    break;
                }
            }

            if (
                !$balanceColumn ||
                !in_array('app_user_id', $walletColumns, true) ||
                !in_array('app_user_id', $transactionColumns, true) ||
                !in_array('amount', $transactionColumns, true)
            ) {
                $this->error(
                    'Unsupported schema. Wallet balance or ledger columns need review.'
                );
                $hasIssues = true;
                continue;
            }

            $wallets = DB::table($walletTable)
                ->select('app_user_id', $balanceColumn)
                ->get()
                ->keyBy('app_user_id');

            $ledgerTotals = DB::table($transactionTable)
                ->select('app_user_id')
                ->selectRaw('COALESCE(SUM(amount), 0) AS ledger_total')
                ->groupBy('app_user_id')
                ->get()
                ->keyBy('app_user_id');

            $userIds = $wallets->keys()
                ->merge($ledgerTotals->keys())
                ->unique();

            $mismatches = 0;
            $missingWallets = 0;

            foreach ($userIds as $userId) {
                $wallet = $wallets->get($userId);
                $ledger = $ledgerTotals->get($userId);

                if (!$wallet) {
                    $missingWallets++;
                    $mismatches++;
                    $this->line(
                        "Missing wallet: app_user_id={$userId}, ledger_total={$ledger->ledger_total}"
                    );
                    continue;
                }

                $walletBalance = (float) $wallet->{$balanceColumn};
                $ledgerBalance = (float) ($ledger->ledger_total ?? 0);

                if (abs($walletBalance - $ledgerBalance) > 0.0001) {
                    $mismatches++;

                    $this->warn(
                        "Mismatch user={$userId} wallet={$walletBalance} ledger={$ledgerBalance}"
                    );
                }
            }

            $this->line('Wallet count: ' . $wallets->count());
            $this->line('Ledger users: ' . $ledgerTotals->count());
            $this->line('Missing wallets: ' . $missingWallets);
            $this->line('Balance mismatches: ' . $mismatches);

            if ($mismatches > 0) {
                $hasIssues = true;
            } else {
                $this->info('No balance mismatch detected.');
            }
        }

        $this->newLine();
        $this->info('========== AUDIT FINISHED ==========');

        if ($hasIssues) {
            $this->error('Review required. No automatic correction was performed.');
            return self::FAILURE;
        }

        $this->info('All supported ledger checks passed.');
        return self::SUCCESS;
    }
}
