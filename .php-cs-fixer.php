<?php

require_once $_SERVER['HOME'] . '/.config/.composer/vendor/autoload.php';

use vena\WordPress\PhpCsFixer\WordPressRuleSet;

$config = new PhpCsFixer\Config();
$ruleSet = new WordPressRuleSet();

return $config
    ->setRules($ruleSet->getRules())
    ->registerCustomFixers($ruleSet->getCustomFixers())
    ->setFinder(
        PhpCsFixer\Finder::create()
            ->exclude([
                'vendor',
                'node_modules',
                'tests',
                'dist',
                'build',
            ])
            ->name('*.php')
    )
    ->setRiskyAllowed(true)
    ->setUsingCache(false);
