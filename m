Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1011A606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 17:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yNI5nFLH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrYsv2k26z3bwd;
	Sat, 19 Dec 2026 04:04:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10d::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797613475;
	cv=pass; b=iGznaYa2CS2zDEjNcUyaIojVUoR8SW8LpZQ9dBxR7rv3jAzBDjCqO0MDqmigdj0FGM1kjg4Uh4AujtL7lSVECdeTP7DDmVwewfTqqFDxu2KmEqR5USD0SAJiln7s3AMlTuQIjj9Wlpx88AA3S0ylMiL6vf/2vvBDKFCH80hv60VOOko87EGOU4Imcl9WO11I4aDbxWSksWPsUD+0UcbDDKPnhqdHQpnic4UVWyVrF8IPjkxh2zudDx3GYs2lRwqmIXvf/2eSdAbIXZ2ptxbcf9crouxgYzLXpnrbXB8OQw5YFWejCowRKpMp6fdBaTvydamawFNyV1nrDPp1uv3XIQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797613475; c=relaxed/relaxed;
	bh=lzvnfPuhSoYqheIN8h8k97T8SMm1EoCp0GTCO6AgIv4=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=baH7WlmZQafMTQjhSloLbxCM28b0i5u/clxtiCFhjW1Q3QTeMw+jH5ZT2NdAGafSlcqEBscGwcedosFpKprVLe/MsFH4aorMBDXkDayeIzv4qNBEFX+CfJfV3Ys+fHjsL4mo1uApI3prFMv01QlJJg2XCSxkgb+4Ifc6CrNMFhH+CrEa64v3aN+L3JXFao4IUnWKQ7nXHokA3WboTmM62zl75pYfgbecVsDXbDRALMXEQlYPm/Xt4lhGBH4nwgVnPGIxkiFHG6RtQGkSYkP02jb3jSiQI3zi7ys/D8IHljjU/ByFaQD87QJI1OWDzMz/wN1AlqljKWt8/Yg3FOgtGw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com; dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yNI5nFLH; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10d::1; helo=sn4pr2101cu001.outbound.protection.outlook.com; envelope-from=brett.creeley@amd.com; receiver=lists.ozlabs.org) smtp.mailfrom=amd.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yNI5nFLH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=amd.com (client-ip=2a01:111:f403:c10d::1; helo=sn4pr2101cu001.outbound.protection.outlook.com; envelope-from=brett.creeley@amd.com; receiver=lists.ozlabs.org)
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazlp170120001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10d::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrYss2P7pz3bmc;
	Sat, 19 Dec 2026 04:04:32 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tN4HFDeOnxBcaL5aLa8JUloshROHnlw1DIBHDXgXivtDXiDI02QL3//ySivUOMuypAG4VYWV28t3IHv78y84IVsimRNBnwQtd4UznkUbIL33VHICBtlbzyegPRYny09BdmnZY2krV1FHMcUYswCsHQr6M43hCQQOwUA/kasTU8edaowRajIQ8Jo+okf8b0NnQzXToRXBbfN+gHnxNJUkck3C7qxPkTKooZZm03ydxxasde1ROLcqWynzC+i8slHcnhrGGLVFmu5LkGpEDR+Am0adhuPI4AnJAeR93IVeivUF+soQIOg939VFiW102oBoWkEqXnkmSeaBPOLFUiDX3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lzvnfPuhSoYqheIN8h8k97T8SMm1EoCp0GTCO6AgIv4=;
 b=l68bD/iuZ/2wvY1wet+JZxPnFCuKRCkJ/Lq6hek+6sSAanN70QhoeAMLHFerMmDjDRcqsZRmrkwCe9HVM1a3rC22hmeDQlsKL3g/X057Dkqg/oow9T/v9w6KkhYvZjb62iUyr/gjZ90noTT12NH/oUlcj/0nPnzwD0+D5vqh8eBoOPmWQGEDfwDcWucrtMveGr0h0cqU4hz87eco9stgjbHxFxFljkwNeK0QdcfpIVizTTZ3aufddG8T2lPEtnk9XKU6pJWTgZ8nKi+NRvOF25WOMvZt5QFkEYTz9NGIJrwcY2yeQ49ILl8Gdy+NwItlhxPQBT9M2brwhdPRaP+1vA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lzvnfPuhSoYqheIN8h8k97T8SMm1EoCp0GTCO6AgIv4=;
 b=yNI5nFLH38/Lkjzh6vIfnDfXPo6XcnhAvtNi0VsJgdy/EmO/jGq5l8R0uQVYUfmCPB+k5FRI3N6OtrOvZXdVHSR8lZJ+1/VBeZ9UkWHILAbbiYAQ+nTDIAtKLJqlGO+vDRvdjZssugFapJ+5eQLHkfimzqe562lN4ifI5MtKxBA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CH0PR12MB5387.namprd12.prod.outlook.com (2603:10b6:610:d6::17)
 by SJ2PR12MB7823.namprd12.prod.outlook.com (2603:10b6:a03:4c9::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 17:04:00 +0000
Received: from CH0PR12MB5387.namprd12.prod.outlook.com
 ([fe80::caa2:e846:62b3:33d9]) by CH0PR12MB5387.namprd12.prod.outlook.com
 ([fe80::caa2:e846:62b3:33d9%5]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 17:03:59 +0000
Message-ID: <5b2b839e-ff4c-44a8-91e2-2933817fc98c@amd.com>
Date: Fri, 18 Dec 2026 09:03:38 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 20/20] hwmon: Unify style of various *_device_id arrays
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Guenter Roeck <linux@roeck-us.net>
Cc: Ethan Jimmy <duhxu0@gmail.com>, Jean Delvare <jdelvare@suse.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 Aleksa Savic <savicaleksa83@gmail.com>, Jack Doan <me@jackdoan.com>,
 George Joseph <george.joseph@fairview5.com>, Joel Stanley <joel@jms.id.au>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
 <billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>,
 Eugene Shalygin <eugene.shalygin@gmail.com>,
 Luca Tettamanti <kronos.it@gmail.com>, Ed Brindley <kernel@maidavale.org>,
 Denis Pauk <pauk.denis@gmail.com>,
 Javier Carrasco <javier.carrasco.cruz@gmail.com>,
 Marius Zachmann <mail@mariuszachmann.de>,
 Wilken Gottwalt <wilken.gottwalt@posteo.net>, =?UTF-8?Q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, Juerg Haefliger <juergh@proton.me>,
 Marius Cristea <marius.cristea@microchip.com>, Kevin Jia <kjia@nexthop.ai>,
 Cryolitia PukNgae <cryolitia@uniontech.com>,
 Tim Harvey <tharvey@gateworks.com>, Jean-Marie Verdun <verdun@hpe.com>,
 Nick Hawkins <nick.hawkins@hpe.com>,
 Nikita Dubrovskih <testname142@gmail.com>, James Seo <james@equiv.tech>,
 Andre Werner <andre.werner@systec-electronic.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>,
 Brett Creeley <brett.creeley@amd.com>, =?UTF-8?Q?Carsten_Spie=C3=9F?=
 <mail@carsten-spiess.de>, Robert Marko <robert.marko@sartura.hr>,
 Guillaume Ligneul <guillaume.ligneul@gmail.com>,
 Charles Keepax <ckeepax@opensource.cirrus.com>,
 Richard Fitzgerald <rf@opensource.cirrus.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
 Victor Duicu <victor.duicu@microchip.com>, Zev Weiss
 <zev@bewilderbeest.net>, Ban Feng <kcfeng0@nuvoton.com>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Jonas Malaco <jonas@protocubo.io>, Ninad Palsule <ninad@linux.ibm.com>,
 Abdurrahman Hussain <abdurrahman@nexthop.ai>,
 Vasileios Amoiridis <vasileios.amoiridis@cern.ch>,
 Leo Yang <leo.yang.sy0@gmail.com>,
 Cedric Encarnacion <cedricjustine.encarnacion@analog.com>,
 Delphine CC Chiu <Delphine_CC_Chiu@Wiwynn.com>,
 Sanman Pradhan <psanman@juniper.net>, Noah Wang <noahwang.wang@outlook.com>,
 Wensheng Wang <wenswang@yeah.net>, Yuxi Wang
 <Yuxi.Wang@monolithicpower.com>, Cosmo Chou <chou.cosmo@gmail.com>,
 Saravanan Sekar <sravanhome@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Charles Hsu <hsu.yungteng@gmail.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Duke Du <dukedu83@gmail.com>, =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?=
 <linux@weissschuh.net>, Sudeep Holla <sudeep.holla@kernel.org>,
 Cristian Marussi <cristian.marussi@arm.com>,
 Benedikt Niedermayr <benedikt.niedermayr@siemens.com>,
 Michael Walle <mwalle@kernel.org>,
 Steen Hegelund <Steen.Hegelund@microchip.com>,
 Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com,
 Changhuang Liang <changhuang.liang@starfivetech.com>,
 Maximilian Luz <luzmaximilian@gmail.com>, Ivor Wanders <ivor@iwanders.net>,
 Eric Tremblay <etremblay@distech-controls.com>,
 Luka Perkov <luka.perkov@sartura.hr>, Igor Reznichenko
 <igor@reznichenko.net>, Roger Lucas <vt8231@hiddenengine.co.uk>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, linux-hwmon@vger.kernel.org,
 linux-input@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-aspeed@lists.ozlabs.org, linuxppc-dev@lists.ozlabs.org,
 patches@opensource.cirrus.com, asahi@lists.linux.dev,
 openbmc@lists.ozlabs.org, arm-scmi@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
 <4c9cb6e8319214ec2602188995f56b0a6ab60eb6.1797606280.git.u.kleine-koenig@baylibre.com>
Content-Language: en-US
From: "Creeley, Brett" <bcreeley@amd.com>
In-Reply-To: <4c9cb6e8319214ec2602188995f56b0a6ab60eb6.1797606280.git.u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0137.namprd04.prod.outlook.com
 (2603:10b6:303:84::22) To CH0PR12MB5387.namprd12.prod.outlook.com
 (2603:10b6:610:d6::17)
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR12MB5387:EE_|SJ2PR12MB7823:EE_
X-MS-Office365-Filtering-Correlation-Id: 89f605b4-db95-40a6-5952-08df5d28e8b0
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|11063799006|4143699003|56012099006|22082099003|18002099003|261021121427099003|261022105027099003|261021135927099003|261028144727099003|261022113327099003|261026130827099003|261021130227099003|261026140227099003|261026135527099003|261022115727099003|261021133027099003|261009223027099003|261026121527099003|261021123027099003|261022075727099003|10067099003|261102123227099003|41080700001;
X-Microsoft-Antispam-Message-Info:
 WT8GyXa7U1qMKPkypBxitVYvX96qPmKIPk/Uz382V8D5u+nop7Uz4zTqTJapEjdnz7EwbgmWlT7LKBefqH7xVdn0tBURIMRh0obwlbsKSzXmMUG7UFSiXibS1RnfmWWWxFqNny20pDZNK08Dn0Xjt7QkhG99vgrXkm+jgL1H+FgB6hycTiuv51qNP5ViSO+F/s8ne3bAbc3YuBrYhxsvauMPUZD9sOkSEfiaEzENnNEkldub0s5uSnXf4+L4SUj121OFiIadPULAwBHEGtAEVSB0TlH9QOu8wGgk4K6hiwgx9fb98q9h2FJVtIJNTv/n7V2gHrlF/PDaLCzZLAIXCKb9yW49FWbDeKlrvRfphbYpVZNawxvF4BVJmqUUigARYCi1sd9fH7/WWTJpBMl+3JDorhxNTu6zWUYGUxNmNaBYLBeB/10c1LMkXP6kW9G1AiyD+m8CIzW5Y9cjQfWjGt5iq0V6AaqWzSezXyC08DWs1i2n/KdLxFHkN4veYX58s/uuOMlpdvnJzjQwWo1UK1rNoXqIXtHct7ccxCIl2Acu5sWZrEhqE3nZ8DYlibsNP82TxrW8npD5Xo8j71T9eNJIlwrGycENBFcG1KBWodfkbjZh7oxo/bvPFq9LZxUnXBwo5SR8vS7K41JjeD6RECkeKhhmCmMZWralptaurhWED+sDNoS97xCQe9Ebt7ylGCi5pqdIKZn5VrbpC9i+cw==
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR12MB5387.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261021135927099003)(261028144727099003)(261022113327099003)(261026130827099003)(261021130227099003)(261026140227099003)(261026135527099003)(261022115727099003)(261021133027099003)(261009223027099003)(261026121527099003)(261021123027099003)(261022075727099003)(10067099003)(261102123227099003)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?eEpweStaVGNJSk51cVJpVXVlV29nRXhLMHl2ODdQYnNYQ2hDSnRXV0gvNEV5?=
 =?utf-8?B?d3ExalVKUHBJazVadkZ5Q0JSMnpSclNBc091a1BEdWVBeFJodlUvVXYyR2ph?=
 =?utf-8?B?Rjh3SFZDRVAyOFYrNmcyeFFCVXRwZnpoRzk0bXUzK1JXMHdvVk05VC9lSmZ1?=
 =?utf-8?B?UWc4NEs5VWhrMXo1aGZsSlB6N29yME9Kb0kwV1lwSEtPQU9YOVgxRTkxL3gx?=
 =?utf-8?B?RUN5RElaNnU0TkZtd1dEczlic3dyOGlJTmVtbzdGN3h1Uk9za0FpSVFkTGNw?=
 =?utf-8?B?QzhGbzZQYkpDd29Oc3ZoOENLaFdmQThBaGlVRkRVS2srL0ZqUHJLZjhNV0dn?=
 =?utf-8?B?cm9KcE5lS2FUNTNhMDB3MHhrSU0vMTlHNFRPUng1anBrSUJDT0kyUFBna0dv?=
 =?utf-8?B?T3c5NFMwOHV2QzVHNmlHcXJsZ3haQVp3Q3pDRHlvRXk4Q200dlo3OG5pTXkw?=
 =?utf-8?B?cyt1a0FEb1lDMVE3ajY2VGV5TkFDQkxDYlh1aVBGclRwOWMyYUlxQVZUMkJa?=
 =?utf-8?B?Z0RlVW1tL3BwL3hJei94MXZkeUZ6UHpreHZnUEpYbXhLaTFQZmtUeXVYbTNJ?=
 =?utf-8?B?UXM3SGM4c0M3VTZhVU5SSUF4OW0yalNjTHBhNE9yMXB0ZktqWVNlQVFScyty?=
 =?utf-8?B?ZzRza0pOVGRzbUFKYnhQdG43b3VhK2hCRHFZRDJ0RWtWeWxja1J3dmtDM2lZ?=
 =?utf-8?B?QWJUNTF0M0VUNllGQTF4RjJ0ODhBcmcxd2J4dWtlL0hTeFFrcjdIUjFqRjE5?=
 =?utf-8?B?MSs0eEJXb0dNejdJRXJtcjgyK0I2WHR6eE1ZbDNHL3hmZ1ZLWXBldTdJc21l?=
 =?utf-8?B?d0xWOTlhUW51UldHY0FlSXp2OEpVdk9qTHQvK203YTh6dENWNjY2a2crNWJy?=
 =?utf-8?B?ZGdsSkxaUUlpT3RubDdHZVJPcEk5TmJhZzlZMFVpYlBNRjdCMFViMW9hdWZ4?=
 =?utf-8?B?L1B1NkJEeUNDOEhKT3pOeWo3NG4xVlFYQlByeGNKWnZ2eStsRWFzMEdaQlBa?=
 =?utf-8?B?TjRWbkZvaDBOMk5IR1dhczBGQ1YzT3JTb1NaQjRWdWR5V0NBV3U3RHpmd09k?=
 =?utf-8?B?djYzL0ZyRkh6ajJIM1VQRys1OHhmaHBKZmpvQis3QnFOc1dObDRkNERuRVF6?=
 =?utf-8?B?ancvOFoxYThjTlpqNWVRZFRrMkdkVEdIbVovcVFjdnhESXdyY1ZDNndWa2Ny?=
 =?utf-8?B?Z2ZVU2puWWE4L2NQVkRpYjBYKzdzdmVFNENkZStZcjQ3Zmt4MHFVcE04VG94?=
 =?utf-8?B?a2dGdVBnckZQQWtsVjA4bXVLZFVJOC9xTEpLYVVRdGQzRDd6Y1g1ZUxsTHAv?=
 =?utf-8?B?SzJ0aHV4cG5DdVJLMHVpSkI3cU5pS0RqM0FVekpqa0NqeFJ6RG9tdGxvcnBJ?=
 =?utf-8?B?MW9pcGhxMU1mWXhTSDR2RHpkRjV6VysyWXVsMmlVNnMvMDJZM2llUW9HY0R2?=
 =?utf-8?B?RytNalJxVFVXTGZPb0w0NVVxUWZLUG9jYUpLTVRncEdVa0QwQzhBeGluQWtZ?=
 =?utf-8?B?QVM3MDlYNm9saHhlSDB5blVsM2l2YXE1WTJMRWd5NldtOThRMzVGOEc5NzBJ?=
 =?utf-8?B?Mml2L2dyM01ESUVnNVVjMUNsVVk1c3ZrWGNKS2g3czI0RFdwMjJOTXFDWWg0?=
 =?utf-8?B?RFVBeFhwNER3OHZZZjVRNjIzM1hsaXFrclI3T2pLRGcvSVMySHpqV0tOZUtx?=
 =?utf-8?B?eHBHbUFJSmhpQTltK01PY1JwZU5UNGNVVklIbEMrakEzSE00ekRJMUoxVmJT?=
 =?utf-8?B?T0hDUFM1Nk1hZXF4TUJ1c3UyR3ZPL3BGWlpyNEh5aForMDREL3FJQVZrc2E0?=
 =?utf-8?B?Z2U0OVVkK3ZEcGVMOGRMaHBZYldtcEhSMW5ncHhBMzE1OGxEdS95U3NHcDNV?=
 =?utf-8?B?TUZ1QWt2VGJJRGNJVUhDRURUUEdlY09sTDNmSjc4bVhEczB6TGtxRXQzRXM2?=
 =?utf-8?B?ZTdudjZVZlluSjBhemZFcVZNWTh4MkxuSXNJQ3UwM0s3cWVVcGFmbGVSYlBH?=
 =?utf-8?B?cHFLd24yWEo1Yi9LTHpzUnBCc2NsMDNEU1BFY242ak16ZENaaHA5OG45Nkhj?=
 =?utf-8?B?eGJSUmFTeDRTZ0FaRTFxRktFdzdNSFRTb1RicnU1R3ZFSGlZS1ZpckhpRWk3?=
 =?utf-8?B?QnVVVDZrZEt4MEtRV3hDYlNPWm9BTkxLcmFJZlgxdXp5dDAvUm4xQzNidXRE?=
 =?utf-8?B?Z3Z6S3dmWjdkOEdCWXExbldWSlFEM2hyVUw0WEc2VXZJZHZ2V2ozaUswWHRn?=
 =?utf-8?B?OE1pcUtEaWRHQlhPNmRGNVF3RkNNUitlVWlzNlRZUDk1eXdaTHJrcE9iUm9O?=
 =?utf-8?Q?0sl3duTyQfKk6Rwz50?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89f605b4-db95-40a6-5952-08df5d28e8b0
X-MS-Exchange-CrossTenant-AuthSource: CH0PR12MB5387.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:03:59.7835
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nBzE0g5Niieg3mgs7waadabc0OD7QeuXkiXPQykEhxtr4JKXptghn1pv1d2djahrJ9383K0IMyJmYdOKjdhN4Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7823
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 7:28 AM, Uwe Kleine-König wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
>
>
> Align all the arrays of *_device_id to the most common style used in the
> whole tree. That is:
>
>   - Use a space after the opening { and before the closing } in a struct
>     initializer. A single space for an otherwise empty initializer.
>   - Use a comma after a member initializer unless the closing } is on
>     the same line
>   - Put individual member initializers on their own line if there is more
>     than one in a single struct and use tabs to indent these
>   - No comma after the list terminator
>   - Put the MODULE_DEVICE_TABLE() macro directly after the arrays
>
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
> ---
>   drivers/hwmon/acer-aspire14-ec.c       |   2 +-
>   drivers/hwmon/ad7314.c                 |  13 +-
>   drivers/hwmon/ad7414.c                 |   2 +-
>   drivers/hwmon/ad7418.c                 |  26 +-
>   drivers/hwmon/adc128d818.c             |   2 +-
>   drivers/hwmon/adcxx.c                  |  19 +-
>   drivers/hwmon/adm1025.c                |   9 +-
>   drivers/hwmon/adm1031.c                |   9 +-
>   drivers/hwmon/adm1177.c                |   2 +-
>   drivers/hwmon/adm9240.c                |  13 +-
>   drivers/hwmon/ads7828.c                |  15 +-
>   drivers/hwmon/adt7310.c                |   2 +-
>   drivers/hwmon/adt7462.c                |   2 +-
>   drivers/hwmon/adt7475.c                |  27 +-
>   drivers/hwmon/aht10.c                  |  29 +-
>   drivers/hwmon/amc6821.c                |   1 -
>   drivers/hwmon/aquacomputer_d5next.c    |   1 -
>   drivers/hwmon/as370-hwmon.c            |   2 +-
>   drivers/hwmon/asc7621.c                |  10 +-
>   drivers/hwmon/aspeed-g6-pwm-tach.c     |   2 +-
>   drivers/hwmon/aspeed-pwm-tacho.c       |   6 +-
>   drivers/hwmon/asus-ec-sensors.c        |   5 +-
>   drivers/hwmon/asus_atk0110.c           |   4 +-
>   drivers/hwmon/asus_rog_ryujin.c        |  27 +-
>   drivers/hwmon/asus_wmi_sensors.c       |   2 +-
>   drivers/hwmon/chipcap2.c               |   2 +-
>   drivers/hwmon/corsair-cpro.c           |   2 +-
>   drivers/hwmon/corsair-psu.c            |   2 +-
>   drivers/hwmon/dell-smm-hwmon.c         |   1 -
>   drivers/hwmon/dme1737.c                |   9 +-
>   drivers/hwmon/ds1621.c                 |  21 +-
>   drivers/hwmon/eic7700-pvt.c            |   2 +-
>   drivers/hwmon/emc1403.c                |  66 +++--
>   drivers/hwmon/emc1812.c                |  31 +-
>   drivers/hwmon/emc2305.c                |   4 +-
>   drivers/hwmon/fs1603.c                 |  54 ++--
>   drivers/hwmon/fschmd.c                 |  29 +-
>   drivers/hwmon/g762.c                   |   2 +-
>   drivers/hwmon/gigabyte_waterforce.c    |   1 -
>   drivers/hwmon/gpd-fan.c                |  11 +-
>   drivers/hwmon/gpio-fan.c               |   4 +-
>   drivers/hwmon/gsc-hwmon.c              |   4 +-
>   drivers/hwmon/gxp-fan-ctrl.c           |   4 +-
>   drivers/hwmon/hih6130.c                |   2 +-
>   drivers/hwmon/honor-fmi.c              |   2 +-
>   drivers/hwmon/hp-wmi-sensors.c         |   2 +-
>   drivers/hwmon/hs3001.c                 |   5 +-
>   drivers/hwmon/i5500_temp.c             |   1 -
>   drivers/hwmon/ibmpowernv.c             |   4 +-
>   drivers/hwmon/iio_hwmon.c              |   2 +-
>   drivers/hwmon/ina209.c                 |   2 +-
>   drivers/hwmon/ina238.c                 |  37 ++-
>   drivers/hwmon/ina2xx.c                 |  61 ++--
>   drivers/hwmon/ina3221.c                |   2 +-
>   drivers/hwmon/ionic-hwmon.c            |   4 +-
>   drivers/hwmon/isl28022.c               |   2 +-
>   drivers/hwmon/jc42.c                   |   2 +-
>   drivers/hwmon/kbatt.c                  |   2 +-
>   drivers/hwmon/kfan.c                   |   2 +-
>   drivers/hwmon/lan966x-hwmon.c          |   2 +-
>   drivers/hwmon/lan969x-fan.c            |   2 +-
>   drivers/hwmon/lenovo-ec-sensors.c      |   2 +-
>   drivers/hwmon/lm63.c                   |  27 +-
>   drivers/hwmon/lm70.c                   |  29 +-
>   drivers/hwmon/lm73.c                   |   3 +-
>   drivers/hwmon/lm75.c                   | 201 ++++++++-----
>   drivers/hwmon/lm78.c                   |   9 +-
>   drivers/hwmon/lm83.c                   |   9 +-
>   drivers/hwmon/lm85.c                   |  75 +++--
>   drivers/hwmon/lm87.c                   |   2 +-
>   drivers/hwmon/lm90.c                   | 257 +++++++++++------
>   drivers/hwmon/lm92.c                   |   9 +-
>   drivers/hwmon/lm95234.c                |   9 +-
>   drivers/hwmon/lm95245.c                |   2 +-
>   drivers/hwmon/lochnagar-hwmon.c        |   2 +-
>   drivers/hwmon/ltc2945.c                |   1 -
>   drivers/hwmon/ltc2947-core.c           |   2 +-
>   drivers/hwmon/ltc4151.c                |   2 +-
>   drivers/hwmon/ltc4222.c                |   1 -
>   drivers/hwmon/ltc4260.c                |   1 -
>   drivers/hwmon/ltc4261.c                |   1 -
>   drivers/hwmon/ltc4282.c                |   2 +-
>   drivers/hwmon/ltq-cputemp.c            |   2 +-
>   drivers/hwmon/macsmc-hwmon.c           |   2 +-
>   drivers/hwmon/max1111.c                |  19 +-
>   drivers/hwmon/max16065.c               |  26 +-
>   drivers/hwmon/max1619.c                |   5 +-
>   drivers/hwmon/max1668.c                |  13 +-
>   drivers/hwmon/max31730.c               |   2 +-
>   drivers/hwmon/max31760.c               |   2 +-
>   drivers/hwmon/max31827.c               |  19 +-
>   drivers/hwmon/max6639.c                |   5 +-
>   drivers/hwmon/max6650.c                |  15 +-
>   drivers/hwmon/max6697.c                |  63 +++--
>   drivers/hwmon/mc13783-adc.c            |   5 +-
>   drivers/hwmon/mc34vr500.c              |   2 +-
>   drivers/hwmon/mcp3021.c                |  18 +-
>   drivers/hwmon/mcp9982.c                |  41 ++-
>   drivers/hwmon/nct6775-i2c.c            | 108 +++++--
>   drivers/hwmon/nct7363.c                |   4 +-
>   drivers/hwmon/npcm750-pwm-fan.c        |  11 +-
>   drivers/hwmon/nsa320-hwmon.c           |   4 +-
>   drivers/hwmon/ntc_thermistor.c         |  84 +++---
>   drivers/hwmon/nzxt-kraken2.c           |   1 -
>   drivers/hwmon/nzxt-kraken3.c           |   1 -
>   drivers/hwmon/nzxt-smart2.c            |   5 +-
>   drivers/hwmon/occ/p8_i2c.c             |   2 +-
>   drivers/hwmon/occ/p9_sbe.c             |   2 +-
>   drivers/hwmon/pmbus/acbel-fsg032.c     |   2 +-
>   drivers/hwmon/pmbus/adm1275.c          |  73 +++--
>   drivers/hwmon/pmbus/adp1050.c          |  38 ++-
>   drivers/hwmon/pmbus/aps-379.c          |   2 +-
>   drivers/hwmon/pmbus/bel-pfe.c          |  10 +-
>   drivers/hwmon/pmbus/bpa-rs600.c        |  11 +-
>   drivers/hwmon/pmbus/crps.c             |   2 +-
>   drivers/hwmon/pmbus/d1u74t.c           |   4 +-
>   drivers/hwmon/pmbus/dps920ab.c         |   5 +-
>   drivers/hwmon/pmbus/e50sn12051.c       |   2 +-
>   drivers/hwmon/pmbus/fs1412.c           |  18 +-
>   drivers/hwmon/pmbus/fsp-3y.c           |   9 +-
>   drivers/hwmon/pmbus/hac300s.c          |   2 +-
>   drivers/hwmon/pmbus/ibm-cffps.c        |  21 +-
>   drivers/hwmon/pmbus/ina233.c           |   2 +-
>   drivers/hwmon/pmbus/inspur-ipsps.c     |   2 +-
>   drivers/hwmon/pmbus/ir35221.c          |   1 -
>   drivers/hwmon/pmbus/ir36021.c          |   2 +-
>   drivers/hwmon/pmbus/ir38064.c          |   3 +-
>   drivers/hwmon/pmbus/irps5401.c         |   1 -
>   drivers/hwmon/pmbus/isl68137.c         | 373 +++++++++++++++++++------
>   drivers/hwmon/pmbus/lm25066.c          |  44 ++-
>   drivers/hwmon/pmbus/lt3074.c           |   2 +-
>   drivers/hwmon/pmbus/lt7182s.c          |   2 +-
>   drivers/hwmon/pmbus/ltc2978.c          | 133 ++++++---
>   drivers/hwmon/pmbus/ltc4286.c          |   4 +-
>   drivers/hwmon/pmbus/lx1308.c           |   1 -
>   drivers/hwmon/pmbus/max16064.c         |   1 -
>   drivers/hwmon/pmbus/max16601.c         |  17 +-
>   drivers/hwmon/pmbus/max20730.c         |  37 ++-
>   drivers/hwmon/pmbus/max20751.c         |  21 +-
>   drivers/hwmon/pmbus/max20826.c         |  42 ++-
>   drivers/hwmon/pmbus/max20860a.c        |   4 +-
>   drivers/hwmon/pmbus/max31785.c         |   3 +-
>   drivers/hwmon/pmbus/max34440.c         |  49 +++-
>   drivers/hwmon/pmbus/max8688.c          |   1 -
>   drivers/hwmon/pmbus/mp2856.c           |  21 +-
>   drivers/hwmon/pmbus/mp2888.c           |   5 +-
>   drivers/hwmon/pmbus/mp2891.c           |   4 +-
>   drivers/hwmon/pmbus/mp2925.c           |   6 +-
>   drivers/hwmon/pmbus/mp29502.c          |   4 +-
>   drivers/hwmon/pmbus/mp2975.c           |  28 +-
>   drivers/hwmon/pmbus/mp2985.c           |   6 +-
>   drivers/hwmon/pmbus/mp2993.c           |   4 +-
>   drivers/hwmon/pmbus/mp5023.c           |   5 +-
>   drivers/hwmon/pmbus/mp5920.c           |   1 -
>   drivers/hwmon/pmbus/mp5926.c           |   2 +-
>   drivers/hwmon/pmbus/mp5990.c           |  20 +-
>   drivers/hwmon/pmbus/mp9941.c           |   4 +-
>   drivers/hwmon/pmbus/mp9945.c           |   6 +-
>   drivers/hwmon/pmbus/mpq7932.c          |  11 +-
>   drivers/hwmon/pmbus/mpq82d00.c         |   8 +-
>   drivers/hwmon/pmbus/mpq8646.c          |   4 +-
>   drivers/hwmon/pmbus/mpq8785.c          |  36 ++-
>   drivers/hwmon/pmbus/pim4328.c          |  33 ++-
>   drivers/hwmon/pmbus/pli1209bc.c        |   3 +-
>   drivers/hwmon/pmbus/pm6764tr.c         |   4 +-
>   drivers/hwmon/pmbus/pmbus.c            | 134 ++++++---
>   drivers/hwmon/pmbus/pxe1610.c          |   1 -
>   drivers/hwmon/pmbus/q54sj108a2.c       |  29 +-
>   drivers/hwmon/pmbus/sq24860.c          |   4 +-
>   drivers/hwmon/pmbus/stef48h28.c        |   4 +-
>   drivers/hwmon/pmbus/tda38640.c         |   4 +-
>   drivers/hwmon/pmbus/tda38740.c         |  12 +-
>   drivers/hwmon/pmbus/tps25990.c         |  22 +-
>   drivers/hwmon/pmbus/tps40422.c         |   1 -
>   drivers/hwmon/pmbus/tps53679.c         |  89 ++++--
>   drivers/hwmon/pmbus/tps546d24.c        |   4 +-
>   drivers/hwmon/pmbus/ucd9000.c          |  45 ++-
>   drivers/hwmon/pmbus/ucd9200.c          |  51 ++--
>   drivers/hwmon/pmbus/vt7505.c           |  26 +-
>   drivers/hwmon/pmbus/xdp710.c           |   2 +-
>   drivers/hwmon/pmbus/xdp720.c           |  20 +-
>   drivers/hwmon/pmbus/xdpe12284.c        |   9 +-
>   drivers/hwmon/pmbus/xdpe152c4.c        |   7 +-
>   drivers/hwmon/pmbus/xdpe1a2g7b.c       |   3 +-
>   drivers/hwmon/pmbus/zl6100.c           |  89 ++++--
>   drivers/hwmon/powerz.c                 |   1 -
>   drivers/hwmon/powr1220.c               |  10 +-
>   drivers/hwmon/prom21-xhci.c            |   2 +-
>   drivers/hwmon/pt5161l.c                |   2 +-
>   drivers/hwmon/pwm-fan.c                |   4 +-
>   drivers/hwmon/scmi-hwmon.c             |   2 +-
>   drivers/hwmon/scpi-hwmon.c             |  11 +-
>   drivers/hwmon/sg2042-mcu.c             |   2 +-
>   drivers/hwmon/sht15.c                  |   2 +-
>   drivers/hwmon/sht3x.c                  |  23 +-
>   drivers/hwmon/sht4x.c                  |  18 +-
>   drivers/hwmon/shtc1.c                  |  13 +-
>   drivers/hwmon/simatic-ipc-ec-sensors.c |   3 +-
>   drivers/hwmon/sis5595.c                |   1 -
>   drivers/hwmon/sl28cpld-hwmon.c         |   2 +-
>   drivers/hwmon/sparx5-temp.c            |   2 +-
>   drivers/hwmon/spd5118.c                |   2 +-
>   drivers/hwmon/starfive-pwm-fan.c       |   2 +-
>   drivers/hwmon/stts751.c                |   5 +-
>   drivers/hwmon/surface_fan.c            |   2 +-
>   drivers/hwmon/surface_temp.c           |   2 +-
>   drivers/hwmon/tc654.c                  |   1 -
>   drivers/hwmon/thmc50.c                 |   9 +-
>   drivers/hwmon/tmp102.c                 |   2 +-
>   drivers/hwmon/tmp103.c                 |   2 +-
>   drivers/hwmon/tmp108.c                 |  28 +-
>   drivers/hwmon/tmp401.c                 |  33 ++-
>   drivers/hwmon/tmp421.c                 |  33 ++-
>   drivers/hwmon/tmp464.c                 |  15 +-
>   drivers/hwmon/tmp513.c                 |  18 +-
>   drivers/hwmon/tps23861.c               |   4 +-
>   drivers/hwmon/tsc1641.c                |   2 +-
>   drivers/hwmon/ultra45_env.c            |   2 +-
>   drivers/hwmon/vt8231.c                 |   1 -
>   drivers/hwmon/w83773g.c                |   5 +-
>   drivers/hwmon/w83781d.c                |  19 +-
>   drivers/hwmon/w83795.c                 |   9 +-
>   drivers/hwmon/xgene-hwmon.c            |   4 +-
>   223 files changed, 2573 insertions(+), 1164 deletions(-)
>
> <...>

> diff --git a/drivers/hwmon/ionic-hwmon.c b/drivers/hwmon/ionic-hwmon.c
> index 78143df75a8f..81bb2dac2563 100644
> --- a/drivers/hwmon/ionic-hwmon.c
> +++ b/drivers/hwmon/ionic-hwmon.c
> @@ -473,8 +473,8 @@ static void ionic_hwmon_remove(struct auxiliary_device *adev)
>   }
>
>   static const struct auxiliary_device_id ionic_hwmon_id_table[] = {
> -       { .name = "ionic.hwmon", },
> -       {}
> +       { .name = "ionic.hwmon" },
> +       { }
>   };
>   MODULE_DEVICE_TABLE(auxiliary, ionic_hwmon_id_table);

LGTM.

Thanks,

Brett

<...>
> --
> 2.53.0
>


