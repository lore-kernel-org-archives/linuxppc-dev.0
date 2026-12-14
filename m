Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A519F606A329
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 11:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wFCl5pzZ;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wFCl5pzZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnywK2CHBz2xqL;
	Mon, 14 Dec 2026 22:42:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20f::7" arc.chain="microsoft.com:checkpointcloudsec.com:microsoft.com"
ARC-Seal: i=4; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797248561;
	cv=pass; b=OxwnVD86flqvqoJmWT8zWv4/5ANOdZp2cwVun+8ttFsjZjTKiclYHlZ1+FNaPGmoANRjA/9F98+6mYarUWnxuh0/foNEr9E/ii7E7JPkkoMrTiviqF05baewaaSIPX10tJDP1IqQx6WtAcWgBo7SmrnjzMU/VRuSS6XZAjIC+v8t2wiPNZdiqhjLFg2Oci3Q15WtsPi5C09W13dm3LkyYiqBExZxXFvm1lW55sWiCAif0LTK/YXqwslRix5joxAtv/mHzVO0foI9apamIl3Gmgi4kxMokx/v/IQ7oekiikLT9npGvz+LvzlyCtIl/AHdOSS7QOP3mFqbTj298ghZEQ==
ARC-Message-Signature: i=4; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797248561; c=relaxed/relaxed;
	bh=EIoEV9GNm1qZTLcC/8MkpTetzD58wvAT4foWMii1DQA=;
	h=From:Date:Subject:Content-Type:Message-Id:To:Cc:MIME-Version; b=AC0hskRQFhJ/HdOlFOqSRneD5l5t9Z/GMA7yliV+r7FCaAh3JAPhQwh31NAf5qqS5atS9pY078HigjTbUbGv+sVUkQBf4xMtOTdsulP1YItL4dg4bmatnKFOVn9K6gLRw9a4KteJamUEaRD0s8c641Hk6oCOeTl/A1u4TD73YxDKENs0ruAQE/T+xCpseTwBIVxpZ9bKhd5vGvC7HuXeCSxmn46o3od8entzH7c0zU9cwBKArVV+5rEignoFjzVwBbRRGUk6vyj6FPFrnF0B5UdjGyN0i6ob2LgNF2un1lDb8wZI5TvtgW/2sdwG3eYNO5p8aMBAUFgmuTxICbbEww==
ARC-Authentication-Results: i=4; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com; dkim=pass (2048-bit key; unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wFCl5pzZ; dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wFCl5pzZ; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=josua@solid-run.com; receiver=lists.ozlabs.org) smtp.mailfrom=solid-run.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wFCl5pzZ;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=wFCl5pzZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=solid-run.com (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=josua@solid-run.com; receiver=lists.ozlabs.org)
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20f::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnywH0n8Rz2xpt
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 22:42:38 +1100 (AEDT)
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=Hz+8zHetfqFSxzaAe86dI9eNwgF9kAR4eq+3YyqethxLCugEvdn0Ud0rmIJgOz5MPPhegH1GuQ9UShhCrZRc/e8thb0GmVOrxIfIl9Os6fhK/lAn3ZuqQGQVtZmRLNndc2qfYzMznrL6Kuz1e6b/ERy0DXm0+4ybDVy6wg9E/ZqslDMXeSY6f/Rw8a4YtFbH86gCCzNHvXw7Plm3Dk/T2xURjolai1XZ7zV9Q3p+6G5Sf54G2OH+5pNqhe6roYBae4M8AJ3zQWZPM2hzJyvwvqcqutpevgkb/uBtndAlRny3y/UCQ+vyqSMaKEqp2+B3R349RPKUtsdBw8vnvoEViw==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EIoEV9GNm1qZTLcC/8MkpTetzD58wvAT4foWMii1DQA=;
 b=HkcgfLJfxDIchZw2yvmQChbFSKVPNbm81R6hVQXyEVMBDqOZTr3cCPkbNcTS1be9QJ/epo++jzyA3PIT8A9TCYw+zb3KowR164l7aGDMGgLUhp/0zVxjtcf960F9YhEx/ZhH/Wl+eOJhLkVslKGZoDeFJqi3vBZdlajBzzG2FJ2RVA0EjQtAKPR5wIJzVIXBt8qJ5U8xTbFMo2qYGepcAeD2JdEJpmKrKME1CbZcfc/ul8SaoDabKH4zvtM6Z7xyU/HhASQEf65+u3mMrRMY8HFw4WosA6xVoQ3cqhfWsJ2N1TretcoVoRfpGJj0J+SbaA0wSCl9Tbu6th3C88JDhw==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=fail (sender ip is
 52.17.62.50) smtp.rcpttodomain=kernel.org smtp.mailfrom=solid-run.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EIoEV9GNm1qZTLcC/8MkpTetzD58wvAT4foWMii1DQA=;
 b=wFCl5pzZgezWFMe7DcymOX8Vjr9X5YGyZ4I0BjTM7cXn/EBxj+RmzC2ZtdTIT9kfziIkEcvyl58oB07xGMR0zyL03jyzZjWsvnBhdlL7DvY8aNVsbUIqJccJXDAHGYOtDSBtQR6jieBhURc+6Zhubu1ccvfKh/2tU0FGnHGZVVIfw7YUKpZWo8ZJREKw832xuOQ9ArGkLbXmlOnHh4x1dj7vy3zkK5g54beseiQDTNjknThu2U6hSRfy+gkw4t9ol/cHBuKkGf2sJl5NUbBprYsPBq0l1jvcGejjGLK/nvxSXZ5/OJvk/WB7vAOMzf7xFi6F9UKPeXLQtc8nSaoyjQ==
Received: from ZR0P278CA0046.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:1d::15)
 by AMZPR04MB493897.eurprd04.prod.outlook.com (2603:10a6:20b:7c8::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:42:15 +0000
Received: from ZR1PEPF0000E460.eurprd04.prod.outlook.com
 (2603:10a6:910:1d:cafe::56) by ZR0P278CA0046.outlook.office365.com
 (2603:10a6:910:1d::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:42:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 ZR1PEPF0000E460.mail.protection.outlook.com (10.167.241.58) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:42:15 +0000
Received: from emails-2076861-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-5-5.eu-west-1.compute.internal [10.20.5.5])
	by mta-outgoing-dlp-20-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id D40987F45E;
	Mon, 14 Dec 2026 11:42:14 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797248534;
 b=NmywT2zcRRKcEt+RJqjuu4/vDcCu7RmcyBhQ2fR4O0wEMVO/A10IZGKA3cRXEPAWNF7zJ
 1xq7/0wzyMY+I9m1oiYvUO1XfGk6n2Y5t9FGZw/LexwaIpG3pm2htsAEJBIrkIrPcQB0bzg
 EWotHnuje+hs6uq/rnWO6TSltgYhxbI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797248534; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=EIoEV9GNm1qZTLcC/8MkpTetzD58wvAT4foWMii1DQA=;
 b=BnGfvV030Z8RXU/2O6ji6laP1DtUThV4D8lvBKLa3jOHI1zhu5VXNBglA8mKRZCqcpJ2b
 3lb73iiQzm5SOSrXNuT5GJOnag88pcqa50//EeCcUsCYTK6hiE+pbtKgN7yaIB7gBDl/6Gk
 8ODF2y8EZEFMKVKp2xBaOqORlFh78zM=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EIoEV9GNm1qZTLcC/8MkpTetzD58wvAT4foWMii1DQA=;
 b=wFCl5pzZgezWFMe7DcymOX8Vjr9X5YGyZ4I0BjTM7cXn/EBxj+RmzC2ZtdTIT9kfziIkEcvyl58oB07xGMR0zyL03jyzZjWsvnBhdlL7DvY8aNVsbUIqJccJXDAHGYOtDSBtQR6jieBhURc+6Zhubu1ccvfKh/2tU0FGnHGZVVIfw7YUKpZWo8ZJREKw832xuOQ9ArGkLbXmlOnHh4x1dj7vy3zkK5g54beseiQDTNjknThu2U6hSRfy+gkw4t9ol/cHBuKkGf2sJl5NUbBprYsPBq0l1jvcGejjGLK/nvxSXZ5/OJvk/WB7vAOMzf7xFi6F9UKPeXLQtc8nSaoyjQ==
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by ZR6PR04MB604709.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 11:42:01 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 11:42:01 +0000
From: Josua Mayer <josua@solid-run.com>
Date: Mon, 14 Dec 2026 12:41:56 +0100
Subject: [PATCH] soc: fsl: dpio: Unlink the notification context on
 registration failure
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-dpio-notify-ctx-unlink-v1-1-7290298d033b@solid-run.com>
X-B4-Tracking: v=1; b=H4sIAATWH2sC/x3MTQqEMAxA4atI1gamxT+8irhw0lTDSCqtDg7i3
 ae4/BbvXZA4CifoiwsifyVJ0AxTFkDLpDOjuGywL9sYayp0mwTUsIv/Ie0nHrqKfpAcvbu6bX1
 FNeR4i+zlfMbDeN9/ldD752gAAAA=
X-Change-ID: 20261214-dpio-notify-ctx-unlink-cdcb8577f4c5
To: Ioana Ciornei <ioana.ciornei@nxp.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Haiying Wang <haiying.wang@nxp.com>, Stuart Yoder <stuart.yoder@nxp.com>, 
 Roy Pledge <Roy.Pledge@nxp.com>
Cc: linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-arm-kernel@lists.infradead.org, Josua Mayer <josua@solid-run.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: FR4P281CA0278.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e6::15) To MMZPR04MB400504.eurprd04.prod.outlook.com
 (2603:10a6:190:28::8)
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
X-MS-TrafficTypeDiagnostic:
	MMZPR04MB400504:EE_|ZR6PR04MB604709:EE_|ZR1PEPF0000E460:EE_|AMZPR04MB493897:EE_
client-request-id: f8647a4b-9048-4a27-8349-2c4d6f054b36
request-id: 9ab8ced4-2b35-4dc8-a90e-08df59d7445d
X-MS-Office365-Filtering-Correlation-Id: 5d2a79b4-0102-4a3c-a7c8-08df59d74ceb
X-CLOUD-SEC-AV-Info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|52116014|18002099003|10067099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261028144727099003|261102130727099003|261102123227099003|7136999003|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 UQvSzXsg56r5Nc3tIFvkUMqbjnDyC0FF7+mttFxJ7DzjSWpkvDot/DQYsb6+5E/jwHHYexRq0XLV2SOMaqjdOJJDkFlu+cSN7Xyv8niE8+H4q+BhJ9AltX77mrIVWiT5A5UD8HeZ2IRk/jQxVw11YSWCfsEVPMh/QSTnhn3EHlpQ0PzO8O5V6VEYA6L+Uiza6uFAIllvv0hteA7TK4uOzxqUNo6tfoFktqq+1C9S8QMPWfonjV3zMac1LVKQLvrCjW5YKelnuGXvPLBQjyqCWtdOPi+ylrTO2yu2SVPkmV2O3HHIwzr1t9BkNSjo+OaMkfsdTkV7jI5Zy/9EMJEXyPpIf+X2E1I2La43nLWy1JY5jkAoLia+J1Wm2GOnqmPCw7wL0AzMiMu7eYZZtdrkr4xQqV4KKgqBZ+Wd5OjJKP2pjI4+DgAtLadnZquzjCOA7xikQNxwhS1zcxkTFCO1tkBvvajd8TjGP14YQ+ZkW1f2gTVpcRGJEEsr3kkgcCopnA3+vShAktypgakuVvOmgzRaV5KRLZ/Nkpw7haPr9M/Dln7bh8qSAqY2DYMO+Lk09s0vY6CO4SzzH25Fz3HxcT98cjagwSBYpqZvw8IbafIzx9TFbma4QYpoU5KJhDfQhUe13J0rG+K6FyEQr5gCywZUeSAOf01y8eLi/247HLo=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(52116014)(18002099003)(10067099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261028144727099003)(261102130727099003)(261102123227099003)(7136999003)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 MbRoEC5S1n0d+ScKRpR46JYnzfr9iwscqflMBDSYZFnDQt3B71jjx3hC4epPZ6nJ2nRlYT0OaU7tSo7wIbHYR8Rx3HJHcK2JB8F+LoXnnGobnNIoOZ8c+0K5ex7gKx0KfO2LUxOqHR5zxhwKQHSjKdmcLqfLVMFztVz2G4rQPYsJAVv/O6A+Jdob+XqaGPTFUec5OTz7YJWQiqywsGZ6g2O8VZvVWhup2hzxyORMIVmDtdQ23tUp2eJfX+8gEXgNKsmoUaFtfKHPc7Jfq5/jKz4dPPpdSmjkmKEUfGSc56oWk9kPwkKhSanY0sbejpdjobXaQdVlUnALHCbXXEUvDQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB604709
X-CLOUD-SEC-AV-UUID: 7d5dc57aa3ce49b5a75c7ec099daa51b:solidrun,office365_emails,sent,inline:02433b160fc328ef3f50514079924bf5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WltKnQ2oYENVHjXJwRBi/+HZAwqOBryh14McnbrpVWjUdPo9wgLj+D/idVYdVtHX9wsOK+/XdgWHYYsscSTPg2Y6xzFUhwUufwop6SO/BzoJ0tFVTCUdYOuZcd5nWHuuDobTIZHsu2PRP5udmqfHraqkQu60t5mhRb7/1OOZBV/Kv5/cad86CXbqhna135lOxHElqnefMDVcwF5uos+Jh/RinaFqyAptZ5+aTZ/mW4Aasxw5aXAIb2VdYZWCfa01sc+5S2azP9VQbCh4NZCM+WZeVg6DTqMmgnxNIU4BT4O4cuxvkYEimc1wgQLG2SIbB0uhR7HvWWwGT02CA7UISQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EIoEV9GNm1qZTLcC/8MkpTetzD58wvAT4foWMii1DQA=;
 b=pOspOa0PJHMcmB36Hp5YZXeeTJIKTCwvPaKuf2Js5LttqWmhP/ffZsJzdNW0yQsvIi8G/zOQsc5O5nwAfnU0zjKDWKe1ojMZVGqffttMSQ5hjWnAFBzV2JqGI4taVDNKNmRHi+5aBaD/tv+XnleBitFSnRU2C+AxNY9MFKeuAwVz7J+aB8ajJWGqxP7sDXDhWdbZOSQXYrv7LKno9ZRB4IxC/OEx3oqME9mBe4CKzF5x751RV9z3DmCiTO0pSZLPkvPjnBRTAUxta7q3IMRV291Na3TZIBXvyDzjlDG8WXH1lMkDRyjSGk72tbnPdVK2ltmCtaHFJ9d7zHkewX0Pug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E460.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	9ab8ced4-2b35-4dc8-a90e-08df59d7445d
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|14060799003|23010399003|1800799024|376014|35042699022|18002099003|10067099003|261009223027099003|261102123227099003|261102130727099003|261026121527099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261026140227099003|7136999003|56012099006;
X-Microsoft-Antispam-Message-Info:
	M1MY6EnvhAzfK0exYtshYCpb1JkPAwj0JjFJaJPITMJAbTNiyVlWH5kFllDYp6652gfx1YPiaFjoFZYz2n3zfslu35qoMug5aYWH47/2T1bKKeiwPLdu2LbR/I1WxxDsl996vreJ1xRk2vFogBRhtjeq1CR+Ux3hMSwLHbSn1nf7278aXMAJMKYEuX/2won32VctcViR1kp6BIbeNal0bIGaStdViiNqzXMEiC+ConPDcH38m7ta4yGiVhFerDnvOmSoA49OmWNwnSeZo9Bw6+o4cTiOU8QU5eH0vnFfJSQXEema3c8sgd8QR9hiYKfklti3tywyeQFdx9tsfr4d76iaHSugp/koKkWf2u4BJj3/Yvxq0HdpiENjC39k41NxGKVAWHQnXCu4FWS7JC9LUSvz8ECn6zF9Gf//+qGHqEz/uX8L/0KrpYzBjEgkJvaLGo//szfhTpQvMhS5OOW0KwnrgAAgYds7fg1Pp0guzoqtSmeMLC6BSRFo5KPMRr6rxlMQEtu20sqcFb7uoH4bHJqcSPCfSc8+8Wt7W8dyyjYZ+XbpEgyLotU52xG0KN2VDqDQ7MNUlGL7DxcAspppQebVKQPpvEF+qUv9coV5Z2h3a47p7Kmhq+ga7hEjJGu0LKTfd6rt6hzy43NWtMko5aRAFjvG6CQmU0AscFEYvHjILjBg3RYVBsRBM215pipw0ht66NJQIiRZ/S+omZKtdw==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(14060799003)(23010399003)(1800799024)(376014)(35042699022)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261102130727099003)(261026121527099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026140227099003)(7136999003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	pb6M/JrHtefByJZS0nKOVK7clHNoT52G9DSD8f+KISO6+PbzEYg65m0z4zsOWpDo/rdeC0zD9QqJmtRd/+hvrmqKMiSKp90zFrmcMBTnLrf9Ybfko/onujxSZw/nl10xv/VzbKn7Kefp/w/r5OR6vba0gWcflpi4BfgBZeMD8+1TG2Bhv5ApTTRD99HPBc0Q23Pw2EM5oLkFAiirlFpsIPTAA+FZqc/v2CBjzkmwD5ZfDJ+q+D/kwT68H5k9/I9B8O1ZliXyj7sz6A9kEqxny3fAzr2seSb26KVBIx+MauN6LJJbVgNstXra6vzPTdyN+FsKHMV96hxDxt0yDsA14GExbLXFK3O8hDu4EwhqDQJLPji395gDy1o4FPnC75vC/jNwekTcN7FqMvQKlTAyrWSNNuhtFcdRUmFujwsALGrxl32TEhGJq2S/gChfW/aB
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:42:15.2036
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d2a79b4-0102-4a3c-a7c8-08df59d74ceb
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E460.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMZPR04MB493897
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dpaa2_io_service_register() adds the notification context to the DPIO's
list before enabling CDAN generation. If enabling fails, the error is
returned with the context still on the list. Callers such as
dpaa2_eth_setup_dpio() then free the channel that embeds the context,
leaving a dangling list entry that later list operations write through.

Remove the context from the list when enabling CDAN generation fails.

Fixes: 780b626323d7 ("bus: fsl-mc: dpio: add the DPAA2 DPIO service interface")
Assisted-by: LLM
Signed-off-by: Josua Mayer <josua@solid-run.com>
---
 drivers/soc/fsl/dpio/dpio-service.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/fsl/dpio/dpio-service.c b/drivers/soc/fsl/dpio/dpio-service.c
index 317ca50b0c2b7..56969e60d0c03 100644
--- a/drivers/soc/fsl/dpio/dpio-service.c
+++ b/drivers/soc/fsl/dpio/dpio-service.c
@@ -299,6 +299,7 @@ int dpaa2_io_service_register(struct dpaa2_io *d,
 {
 	struct device_link *link;
 	unsigned long irqflags;
+	int err;
 
 	d = service_select_by_cpu(d, ctx->desired_cpu);
 	if (!d)
@@ -316,11 +317,22 @@ int dpaa2_io_service_register(struct dpaa2_io *d,
 	spin_unlock_irqrestore(&d->lock_notifications, irqflags);
 
 	/* Enable the generation of CDAN notifications */
-	if (ctx->is_cdan)
-		return qbman_swp_CDAN_set_context_enable(d->swp,
-							 (u16)ctx->id,
-							 ctx->qman64);
+	if (ctx->is_cdan) {
+		err = qbman_swp_CDAN_set_context_enable(d->swp,
+							(u16)ctx->id,
+							ctx->qman64);
+		if (err)
+			goto err_cdan_enable;
+	}
+
 	return 0;
+
+err_cdan_enable:
+	spin_lock_irqsave(&d->lock_notifications, irqflags);
+	list_del(&ctx->node);
+	spin_unlock_irqrestore(&d->lock_notifications, irqflags);
+
+	return err;
 }
 EXPORT_SYMBOL_GPL(dpaa2_io_service_register);
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261214-dpio-notify-ctx-unlink-cdcb8577f4c5

Best regards,
-- 
Josua Mayer <josua@solid-run.com>


