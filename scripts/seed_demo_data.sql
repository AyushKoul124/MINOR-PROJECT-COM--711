-- ==============================================================================
-- SOCMINT Academic Research Prototype — Offline Demo Seed Data
-- Stored public chats | Offline demo seed | Multi-dialectal
-- ==============================================================================

BEGIN;

-- 1. Monitored channel registry. Kept in step with config/channels.yaml.
-- Retired placeholder handles from the old 30-name list.
DELETE FROM monitored_channels WHERE identifier IN (
  '@isro_updates', '@indianspace_discussion', '@isrospaceupdates', '@indianspaceresearch',
  '@gaganyaan_mission', '@space_india_portal', '@drdo_updates', '@indiandefenceupdate',
  '@defencenewsindia', '@aerospace_defence_india', '@idrw_org', '@bharat_defence',
  '@strategic_affairs_in', '@geopolitics_india', '@indiadiplomacy', '@southasiandefence',
  '@stratfront', '@indiastrategic', '@csir_india', '@indiatechpolicy',
  '@vigyanprasar', '@digital_india_news', '@meity_updates', '@quantum_mission_india',
  '@frontierindia', '@defence_forum_india', '@indiannavy_updates', '@iaf_updates_hub',
  '@criticaltech_india', '@space_defence_hub'
);

INSERT INTO monitored_channels (identifier, display_name, topic_tags, is_active, last_polled_at, last_polled_message_id)
VALUES
  ('@rashtriya_rifles', 'Rashtriya Rifles', '["conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@indian_military_news', 'INDIAN MILITARY NEWS', '["politics", "development", "conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@ghatak_forces', 'GHATAK FORCES', '["conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@indian_army_fact_check', 'INDIAN ARMY FACT CHECK', '["conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@defencesphere', 'DefenceSphere', '["conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@defence_squad', 'Defence Squad', '["conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@hail_indian_army', 'Hail Indian Army', '["conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@war_gore', 'War & Gore', '["conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@war_updates', 'War Updates', '["conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@mapping_conflictmodi_arc', 'MAPPING CONFLICT(Modi Arc)', '["conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@geo_insights', 'GEO INSIGHTS', '["geopolitics", "strategy"]'::jsonb, true, NOW(), NULL),
  ('@grandmasters_of_geopolitics', 'Grandmasters of Geopolitics', '["politics", "governance", "geopolitics", "strategy"]'::jsonb, true, NOW(), NULL),
  ('@strategic_horizons', 'Strategic Horizons', '["geopolitics", "strategy"]'::jsonb, true, NOW(), NULL),
  ('@mediterranean_man', 'Mediterranean Man', '["current_affairs"]'::jsonb, true, NOW(), NULL),
  ('@middle_east_spectator_mes', 'Middle East Spectator — MES', '["geopolitics", "strategy"]'::jsonb, true, NOW(), NULL),
  ('@middleeast_gc', 'MiddleEast GC', '["geopolitics", "strategy"]'::jsonb, true, NOW(), NULL),
  ('@bharatintel360_geopolitical_discussion', 'BharatIntel360 (geopolitical discussion)', '["politics", "governance", "geopolitics", "strategy"]'::jsonb, true, NOW(), NULL),
  ('@bharatintel360', 'BharatIntel360', '["current_affairs"]'::jsonb, true, NOW(), NULL),
  ('@russians_with_attitude', 'Russians With Attitude', '["current_affairs"]'::jsonb, true, NOW(), NULL),
  ('@o_s_i_r_i_s_war_wire_politics_and_satire', 'O S I R I S War & Wire [Politics and Satire]', '["politics", "governance", "conflict", "defense"]'::jsonb, true, NOW(), NULL),
  ('@elitepredators', 'ElitePredators', '["osint", "intelligence"]'::jsonb, true, NOW(), NULL),
  ('@india_sentinel_network', 'India Sentinel Network', '["osint", "intelligence"]'::jsonb, true, NOW(), NULL),
  ('@the_signal_wire', 'The Signal Wire', '["osint", "intelligence"]'::jsonb, true, NOW(), NULL),
  ('@third_eye_osint_analysis', 'Third Eye OSINT & Analysis', '["osint", "intelligence"]'::jsonb, true, NOW(), NULL),
  ('@maxosint_intel', 'MaxOsint Intel', '["osint", "intelligence"]'::jsonb, true, NOW(), NULL),
  ('@international_cyber_digest', 'International Cyber Digest', '["cybersecurity", "osint"]'::jsonb, true, NOW(), NULL),
  ('@intel24x7', 'INTEL24x7', '["current_affairs"]'::jsonb, true, NOW(), NULL)
ON CONFLICT (identifier) DO UPDATE
SET display_name = EXCLUDED.display_name,
    topic_tags = EXCLUDED.topic_tags,
    is_active = true;

-- 2. Create Initial Offline Demo Ingestion Run
INSERT INTO ingestion_runs (id, started_at, completed_at, platform, channel_ids, posts_collected, status)
VALUES (
  '00000000-0000-0000-0000-000000000001'::uuid,
  NOW() - INTERVAL '48 hours',
  NOW() - INTERVAL '47 hours',
  'telegram',
  '["@defence_squad", "@rashtriya_rifles", "@geo_insights", "@mediterranean_man", "@india_sentinel_network"]'::jsonb,
  35,
  'completed'
)
ON CONFLICT (id) DO NOTHING;

-- 3. Seed Realistic Author Profiles for Discussion & Demographic Sampling
INSERT INTO raw_authors (platform, platform_author_id, display_name, bio_text, follower_count, account_created_at, snapshot_at, ingestion_run_id)
VALUES
  ('telegram', 'user_101', 'Aarav Sharma', 'Aerospace engineer & space policy enthusiast | Bengaluru', 120, '2022-01-15'::timestamptz, NOW(), '00000000-0000-0000-0000-000000000001'::uuid),
  ('telegram', 'user_102', 'Vikramaditya', 'Defense analyst, ex-IAF enthusiast. Tracking indigenization | New Delhi', 450, '2021-06-10'::timestamptz, NOW(), '00000000-0000-0000-0000-000000000001'::uuid),
  ('telegram', 'user_103', 'Priya_Tech', 'VLSI designer, semiconductor policy watcher | Hyderabad', 85, '2023-03-20'::timestamptz, NOW(), '00000000-0000-0000-0000-000000000001'::uuid),
  ('telegram', 'user_104', 'Sanjay Verma', 'Geopolitics scholar, maritime strategist | Mumbai', 310, '2020-11-05'::timestamptz, NOW(), '00000000-0000-0000-0000-000000000001'::uuid),
  ('telegram', 'user_105', 'Rohan_K', 'ISRO watcher, astrophysics student | Chennai', 95, '2023-09-01'::timestamptz, NOW(), '00000000-0000-0000-0000-000000000001'::uuid),
  ('telegram', 'user_106', 'Meera Iyer', 'Telecom researcher, digital rights & cybersecurity | Pune', 210, '2022-04-18'::timestamptz, NOW(), '00000000-0000-0000-0000-000000000001'::uuid),
  ('telegram', 'user_107', 'DesiStrategist', 'Tracking South Asian balance of power and deterrence', 540, '2021-08-22'::timestamptz, NOW(), '00000000-0000-0000-0000-000000000001'::uuid),
  ('telegram', 'user_108', 'Ananya Patel', 'Science communicator, space enthusiast | Ahmedabad', 160, '2022-10-12'::timestamptz, NOW(), '00000000-0000-0000-0000-000000000001'::uuid);

-- 4. Synthetic offline sample posts. These sentences were not collected from the chats.
INSERT INTO raw_posts (
  platform, platform_post_id, channel_id, author_id, content_text, content_language,
  view_count, reaction_counts, ingested_at, posted_at, ingestion_run_id, processing_status
)
VALUES
  -- Post 1: ISRO Official Announcement (Supportive, English)
  ('telegram', 'post_1001', '@strategic_horizons', NULL,
   'ISRO successfully completes the initial integration phase for the Gaganyaan orbital module. Environmental control and life support systems (ECLSS) simulated performance validated under high pressure parameters.',
   'en', 15400, '{"👍": 2100, "🚀": 1850, "❤️": 920}'::jsonb,
   NOW() - INTERVAL '36 hours', NOW() - INTERVAL '36 hours', '00000000-0000-0000-0000-000000000001'::uuid, 'pending'),

  -- Post 2: Hinglish Enthusiastic Reaction (Joy, Supportive)
  ('telegram', 'post_1002', '@geo_insights', 'user_101',
   'Kamaal ka achievement hai! Gaganyaan life support tests passed successfully. Proud moment for all Indian space engineers! 🇮🇳🚀',
   'hi', 4200, '{"🔥": 340, "👏": 210}'::jsonb,
   NOW() - INTERVAL '35 hours', NOW() - INTERVAL '35 hours', '00000000-0000-0000-0000-000000000001'::uuid, 'pending'),

  -- Post 3: Objective Technical Critique / Mild Skepticism (Neutral Stance)
  ('telegram', 'post_1003', '@grandmasters_of_geopolitics', 'user_105',
   'ECLSS validation is good, but without human-rated cryogenic upper stage static tests, crewed launch within 2025 timeline looks highly constrained. Need more transparency on TV-D2 launch window.',
   'en', 3100, '{"🤔": 140, "👍": 85}'::jsonb,
   NOW() - INTERVAL '34 hours', NOW() - INTERVAL '34 hours', '00000000-0000-0000-0000-000000000001'::uuid, 'pending'),

  -- Post 4: DRDO Indigenous Trials (Supportive, Pride)
  ('telegram', 'post_1004', '@defence_squad', NULL,
   'DRDO conducts successful flight test of new generation anti-radiation missile (Rudram-II) from Su-30MKI platform off the east coast of Odisha. All propulsion and precision homing objectives achieved.',
   'en', 18900, '{"🎯": 1450, "🇮🇳": 2900, "👍": 1200}'::jsonb,
   NOW() - INTERVAL '30 hours', NOW() - INTERVAL '30 hours', '00000000-0000-0000-0000-000000000001'::uuid, 'pending'),

  -- Post 5: Hinglish Defense Discussion (Joy / Supportive)
  ('telegram', 'post_1005', '@hail_indian_army', 'user_102',
   'Rudram-II testing complete! Indigenous defense R&D steadily replacing imported air-to-surface inventory. Ab SEAD missions mein full self-reliance hoga.',
   'hi', 5600, '{"💪": 410, "🔥": 290}'::jsonb,
   NOW() - INTERVAL '29 hours', NOW() - INTERVAL '29 hours', '00000000-0000-0000-0000-000000000001'::uuid, 'pending'),

  -- Post 6: Sarcastic Post for Advisory Flagging (Valence-Emoji Incongruity, Sarcasm Flag = TRUE)
  ('telegram', 'post_1006', '@indian_army_fact_check', 'user_107',
   'Wah kya baat hai, brilliant procurement planning! Ten years of tender processing and we still await engine sanctions 🙄🙃🤡 Masterstroke of bureaucratic agility.',
   'hi', 2800, '{"😂": 190, "🙄": 145}'::jsonb,
   NOW() - INTERVAL '26 hours', NOW() - INTERVAL '26 hours', '00000000-0000-0000-0000-000000000001'::uuid, 'pending'),

  -- Post 7: Tech Policy Semiconductor Fab (Excitement / Supportive)
  ('telegram', 'post_1007', '@international_cyber_digest', 'user_103',
   'Dholera semiconductor plant cleanroom construction ahead of schedule. First commercial silicon wafers expected by late 2026. India entering the global fab supply chain is monumental for defense microelectronics.',
   'en', 6100, '{"💡": 320, "🚀": 410, "👍": 280}'::jsonb,
   NOW() - INTERVAL '22 hours', NOW() - INTERVAL '22 hours', '00000000-0000-0000-0000-000000000001'::uuid, 'pending'),

  -- Post 8: Cross-Channel Forward for Network Edge Modeling
  ('telegram', 'post_1008', '@defencesphere', 'user_102',
   'Forwarded note: military communications satellite integration is progressing on schedule for mid-year.',
   'en', 3900, '{"🛰️": 280, "👍": 150}'::jsonb,
   NOW() - INTERVAL '18 hours', NOW() - INTERVAL '18 hours', '00000000-0000-0000-0000-000000000001'::uuid, 'pending'),

  -- Post 9: Synchronous Cluster Test 1 (Near-duplicate text for CIB Heuristic detection)
  ('telegram', 'post_1009', '@the_signal_wire', 'user_104',
   'Critical security alert: Unconfirmed foreign cyber probing detected against critical space telemetry infrastructure. Immediate perimeter hardening required.',
   'en', 1200, '{"⚠️": 85}'::jsonb,
   NOW() - INTERVAL '12 hours', NOW() - INTERVAL '12 hours', '00000000-0000-0000-0000-000000000001'::uuid, 'pending'),

  -- Post 10: Synchronous Cluster Test 2 (Same text, different channel, 30s delta)
  ('telegram', 'post_1010', '@india_sentinel_network', 'user_107',
   'Critical security alert: Unconfirmed foreign cyber probing detected against critical space telemetry infrastructure. Immediate perimeter hardening required.',
   'en', 1150, '{"⚠️": 70}'::jsonb,
   NOW() - INTERVAL '12 hours' + INTERVAL '30 seconds', NOW() - INTERVAL '12 hours' + INTERVAL '30 seconds', '00000000-0000-0000-0000-000000000001'::uuid, 'pending')
ON CONFLICT (platform, platform_post_id) DO NOTHING;

COMMIT;
