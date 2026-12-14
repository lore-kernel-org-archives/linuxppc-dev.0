Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2C6606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 15:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JNiv6xsA;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JNiv6xsA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp4Ln6rsTz2ygn;
	Tue, 15 Dec 2026 02:47:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain="microsoft.com:microsoft.com"
ARC-Seal: i=3; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797263249;
	cv=pass; b=NAQRcsU2SYXtZeSUleWznJlRtwyIMRpzr7Fl75SXw9wgrk7snwfz56dMSiRui5wK5gdJ9GT+22RozSK57/s+43rTs+LYdY1MJgmDXLlJ+cZy5DCAQEo2M+Ph2nIfYNlhJf9U9jdnGlI2oK0IQxpF3JHvzalGCZz6fUASbvW0XRzqlm2EKiG4WDSBm4vveD5MCQuUoqztK0+uqpCUTRzV9o1+kdjIvL1tV8E6OcVJEfJgCAZbEpZUcg/6OfzD9CBtQBwuNvclOC+gF96bMm4KzqE/LRiOrM1j8r3/nJaqA4FxWLyo6yTHNJTxNrpMFndZPPdt0mLhDQif6HOuv2V59w==
ARC-Message-Signature: i=3; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797263249; c=relaxed/relaxed;
	bh=MptWeU2MWjoYdBYB/Z9ibELEkv37MHfMmnpkTm1qNzk=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=JbF0ZtgrrDYY1ZU9dTH9dQZernXvDmPBSpegjJNlmqhxeyXPKsmHlYvS7cNOZAU1cCZJLYv9hEOXi0gcqDFIOg+qUSZhhC+/lz/s/5Kxvbk4l/IlQl4sU/pKsKK+4renRm110cs288mvg/YWSfLun8Cbzbr+fEFM7nT4ZUFk+JBcooeN5xCHX+6BEOPxyMisB3rN2KCYVP+9AFwMhgFS72/ZjlKOd6EBnyRwykYwI0EwYTr8NLKXVYPfhLLdBSfZtYrDMn3DtRyIG9WHAb6nWTlhLGvY7oJIXm3eX8MY+W40V97G5SZ04kJ7yXSJMCLi47snfmV0EXHVxUo96FJDMQ==
ARC-Authentication-Results: i=3; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JNiv6xsA; dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JNiv6xsA; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JNiv6xsA;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JNiv6xsA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp4Lm4F2Dz2xNT
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 02:47:28 +1100 (AEDT)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=CZ5pW+ORSz+kDcQEklaCvCs0iLkXJqB+PDaZ2sgrQhTusRLiLdLhG9O+hMkd8D4Ql2TlmX3SbtECXZ3h0TEruYM++NVoSlBsuKt7M38Pk0taSYmE/bLfduzJN49nKorimCKN2VCQYM/HtoKbTs0Y4x7x789WV54EtYSJOSXCLgLMFWaaf6CHlpEASLKR9/eRWq8z42xLShIu9bqIFAIH9sa3JA7TboSy4azwHZ9Ia8zo5QdLkICklpBnv5LAnK6utxwDb+RCA2NnFQpkWgDI5OZtuRS/yD1F3kk8g557JEhmXlcNiP30Awh9gvfva+x4Y1XAfE3qvJGb7MZW+hRZlQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MptWeU2MWjoYdBYB/Z9ibELEkv37MHfMmnpkTm1qNzk=;
 b=CZiO0AUsXoGEgLhboSxTbspjcqmFWAGVLznTnQsLz5sQ23u53/nvNfYGBiutIpx4R/ECsovZKvwvT3f7hVmgGdVGje3RBp+ytC03XsxcSVAFZrmYJ5YV7iWh9k+OwgPtRANnRTpwKpbTxJWzWLREibLZsHaSKY//Phl13FxyGv2XR8+YjEwZyA+F8DFUcI/xMfK6JKLm3RfwZv3rSJTo0Lu/SRmf8DBWAs3V96cVGD1zXEV4uHqUrAvaNOT+FdqVX4PHrLJ+cTgsA5chRl/zH2W9UJzqUX4PZSYTNbNTNJiK5I80a3fxkLSL4k4GVEz0huSjd/SJynsISKiN1Q06Zg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MptWeU2MWjoYdBYB/Z9ibELEkv37MHfMmnpkTm1qNzk=;
 b=JNiv6xsAPU6MS3VdYDex92NxSHn6LDalsirwEPFniS8z6KL4VFglULBg+mIxjo8TwP2JOyvxL91CAZRPlWDOp7F/ZlrwDNOWjA3OHEArB5hnPIebchXe0MGCudb+zzBps2CFCLdjBSoRW4AUHObjCN+h0PlDsGvLJOsYc8Bp9Sk=
Received: from DUZPR01CA0230.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::7) by PAXPR08MB6478.eurprd08.prod.outlook.com
 (2603:10a6:102:159::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 15:47:08 +0000
Received: from DB1PEPF000509F8.eurprd02.prod.outlook.com
 (2603:10a6:10:4b4:cafe::ae) by DUZPR01CA0230.outlook.office365.com
 (2603:10a6:10:4b4::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:47:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509F8.mail.protection.outlook.com (10.167.242.154) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 15:47:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OrkN+zfPAJY2w67HoUV+I4WDflnkH6I2FmOmY1RjhkPp/W8QxW2so+Mx6fvdK40C9OPmeURJ3/GFx33DUpbI9DDx8V8nfc4SDEzyPJSutI9Fr95OB3DmmRupvUfYrJuCcFLyc7p/22yL6/I9B02DU7dJttWJXZNdJXQ5ubWHs9g+U2bympgb/Z6iuSgKeXmkQSspLBNtugYyZOE9zeQxmPAAvWOBKPSfYDi7iToEM22IsQFph0wYOtatdCzV6E3V96cl/JI4QCWiNmSWGABrlODb1gRYtxyUIoY4wPFKNdIJcZEYpu7i7+5OtWRmixcxvSHi4kQwE5RKHTLrdhomdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MptWeU2MWjoYdBYB/Z9ibELEkv37MHfMmnpkTm1qNzk=;
 b=aJVM0c2QvKhtnKot+l19yK5WomE5gWMIIHW3/7Ocpbe6lvKe2lTENQw8h7X/klBEYyBylERUdWEe+VDeI+LohHMIVwf9uME7zggqV8oEtOOWIHHRcTdMdA45Nd1eGeFPz9HXGtkQb7Fi7d/T/hlDsTg5YHpHvaNXHeyoTT6SHRtu6XEri+L4/o5brI0McK4xKdtd1bII/5YRUnsIN/KIegclDejUgizkbtyI6gV8Y7wdibo80L2XFXcKDAqwDgwVe49Jwtix2Eit2ttPAuYFk4Kl4KpbhLVLWnN98WsA1p6y5kgxMYRLfwsPwA3ipNRt2iAFm5RJ5W5h1A9O7xkrnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MptWeU2MWjoYdBYB/Z9ibELEkv37MHfMmnpkTm1qNzk=;
 b=JNiv6xsAPU6MS3VdYDex92NxSHn6LDalsirwEPFniS8z6KL4VFglULBg+mIxjo8TwP2JOyvxL91CAZRPlWDOp7F/ZlrwDNOWjA3OHEArB5hnPIebchXe0MGCudb+zzBps2CFCLdjBSoRW4AUHObjCN+h0PlDsGvLJOsYc8Bp9Sk=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from VI0PR08MB11823.eurprd08.prod.outlook.com (2603:10a6:800:324::5)
 by DU0PR08MB9821.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:46:35 +0000
Received: from VI0PR08MB11823.eurprd08.prod.outlook.com
 ([fe80::694c:3790:be1a:8ddd]) by VI0PR08MB11823.eurprd08.prod.outlook.com
 ([fe80::694c:3790:be1a:8ddd%4]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 15:46:35 +0000
Message-ID: <16e6160b-a887-4b68-a185-eea3aeba90d7@arm.com>
Date: Mon, 14 Dec 2026 15:46:31 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 06/22] ACPI: APEI: GHES: revalidate the error status
 length after copying
To: Jonathan Cameron <jic23@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Tony Luck <tony.luck@intel.com>,
 Borislav Petkov <bp@alien8.de>, Hanjun Guo <guohanjun@huawei.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>,
 Saket Dumbre <saket.dumbre@intel.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Vishal Verma <vishal.l.verma@intel.com>, Dan Williams <djbw@kernel.org>,
 Ira Weiny <iweiny@kernel.org>, Li Ming <ming.li@zohomail.com>,
 Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
 Oliver O'Halloran <oohall@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org, acpica-devel@lists.linux.dev,
 linux-cxl@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-edac@vger.kernel.org, linux-doc@vger.kernel.org,
 pawel.chmielewski@intel.com, rdunlap@infradead.org, justin.he@arm.com,
 David.Hu2@arm.com, Michael.Zhao2@arm.com, icheng@nvidia.com,
 Dmitry.Lamerov@arm.com, maciej.wieczor-retman@intel.com,
 sourabhjain@linux.ibm.com, sashiko-bot@kernel.org
References: <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-0-157aac88560b@arm.com>
 <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-6-157aac88560b@arm.com>
 <20261210005008.1ffd8f84@jic23-hlaptop>
Content-Language: en-GB
From: Ahmed Tiba <ahmed.tiba@arm.com>
In-Reply-To: <20261210005008.1ffd8f84@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PAZP264CA0024.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:122::11) To VI0PR08MB11823.eurprd08.prod.outlook.com
 (2603:10a6:800:324::5)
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
	VI0PR08MB11823:EE_|DU0PR08MB9821:EE_|DB1PEPF000509F8:EE_|PAXPR08MB6478:EE_
client-request-id: a95a01f0-51da-45ab-bd4d-452703568f0e
request-id: 4d73f718-a513-4515-7977-08df59f96ea7
X-MS-Office365-Filtering-Correlation-Id: 8a51574f-bb20-4a20-1b93-08df59f9825d
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info-Original:
 fDMCA8z80qg4DTfyBEcMmjxUhncG7Yg0HehsX5LilDDWSkLwb7KW3PlE6dbIsvQbmjjoQdojSn6WCd2VEdy0AajbcHd1NI8X2tBqpVdGDr0iCSyGBtkzcnYiF/1ZuPKdKMH7K34iUjGZe3qtdPZjMC1/25iSUghY7EkFixN9Qm0kL/s2XUBvJ1yYGoVHs21IWbA0pS6rN5ggqrdmIh0RK7zlSdrjIlLbtzBJqyUg8On4oCERCWeaUWc9p7QRhYu47kMHUoFZZL5irvCAJDVc3rMgrz4HjqEaajC1Z4TtzIyR4G+DmeFkKIPF84TL3zTQ/Zoq1JqOxCNSC563CG7QV5C8EMT5g1C/eR6zByaK1vBWHDGauIlIL4aypFTU1rbo72gQu1RNTWmd1EfT5EdTTbUcAheI310XfEgkrPCbYD0b3mmIYT6ecuKlvcsQgYWYaImi4O8lPNk74tQsTeJ7V+arC6uHTSmeCUg7Z0TGKwT67ZdCa2mx3UUDLvzVeyyHMDEF1LPPlCmnSG40uQarp98XNuraxyWOyWTpbuX9NVzpkoud06OFSlLqYmuSS7RDm4KsBtijcIWC2iscQZ9hZY+W2l/W815+pcwDNymnDGk=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 aUZfy5+eXNXIcNgptTGFEwy8vfoDqEs18vPMZ0evCnWpy6U7ioAsxxiTrVIPBuLsqOHtybIluHWvLGlA7JvKfkQSz5z+60ACxsjaeREKs1MsvqFJ1ulbMcl9mO6JB5xQ10maff1lOxTCDRAiZ+pbYp09olXzPnb9DbLPkXnJdi2K0DFKoQfO0mi08OqhhI+kOZHB3up0ysb5T1BVHUPWKPSZo7IDXtOUHgz7mngRuWDcLmgkFs5fqQu9vN0YRabgHABs+5lAeXw47P2in41fdUzNDH8uuLEuCXgppzAqlplE/4dzpMAnIKweg7T1NWfK6IwBl+MT1cLQ7qKOc7bLmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9821
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509F8.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	4d73f718-a513-4515-7977-08df59f96ea7
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|35042699022|82310400026|23010399003|14060799003|1800799024|7416014|376014|4143699003|5023799004|11063799006|261022105027099003|261022113327099003|261021121427099003|261022075727099003|261026140227099003|261026121527099003|13003099007|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rWre8g/PzWys4r9fJm1UVSmD7xkRxq/F+CwtvFCRgsCZIoKZwmXHOcUJ4RGQW5mwUbqbbG9CSrK576gtfA5y5NgKorWywfIeRGBsjLm2NtXiVUyWxKyTH9y+5bJulSRC2YpYAECkI6aX7CKrT2G69lJD/fBCduHJIsUoZh8kgQMw5SN2Fyhe7cVflhLatTxfDbUyE8JItG7YwdmqM455UGMQM0EMcC254K2pFb1ZElkGrIPlpwbz4HEY5/ULOxBkIiQHozVOjKRU3ffsLOtZ2Zc4IxsUN9/QfZ93WYZtx1zYEmbJXHr5fxqqH647vE3RA7peavUPpy6euQ7tIvIoDptDcgEwqKn8OA/yS4vpjk95mbzARlkrBOqr7PmU3FeR20uR+QoCKIio+7t4tFVoFZUEbDyITQWZfJ4X75X1FcCgNe7NOV6BcrQ+INXjKXWlpb0aD7DBciDGHz2F3ko4O8uMCQDtcrJts+XB4U6bRsAp1A61AMFLTE+/J3jjbIC370zy7XJwA6V8JoBmTgjidB9/7XXuI+MWRvhcmJWFpLmEMjE9KsTMB831hlICjASz8bSo/ErJKNY0vcTvO8gYFH/rSog9pviNlUK8nVWstEEAKfBPx3H49eM825kb6XxT1tmkREOTh4xIwg9/Arcjsw==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(35042699022)(82310400026)(23010399003)(14060799003)(1800799024)(7416014)(376014)(4143699003)(5023799004)(11063799006)(261022105027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261026140227099003)(261026121527099003)(13003099007)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W8Vm7q6yZ+r0TxOB/py5xFaZrGjIa0TnK25gZsXLzJA6IRG9700+h5R1M5aymXfHzcNp6TklOdcEL4yMQPW6QzCmQ8fyX2CbiZ1iz7V7626f2hHypX1zzaxkiy0HRLve8Zc3bcNk2rt+U/pLRzOcsW38HNTquAFj0jQNOs0MLgc8jVW8FuEbXqc9EZL2teqQ5jtr4ib4CNRzZfjolPl9IJuualLa2bhQFPHZRvZ5F0yehpTRQ8zw2prU8PJwbshrsbrFSArDOaAwXupdJXwUXEqBd8Dg6dDTLGLcuM9qKTvlMC89mJvz4kq2DBovAkXaEpLyjxHxSrhvO7h2vzgL6v1afuW7/+QZzkclZ+oY6bDM4eGi66kcZXAjcER8VCxsaalIwYFYZLObKmeLPO7i6yQRvnIgG87YYXBTOzZwKJd1LlcFDDrA7NzMmT8z5X6f
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:47:07.7916
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a51574f-bb20-4a20-1b93-08df59f9825d
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F8.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6478
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 00:50, Jonathan Cameron wrote:
> On Thu, 03 Dec 2026 13:40:11 +0000
> Ahmed Tiba <ahmed.tiba@arm.com> wrote:
> 
>> GHES first reads an error status header to validate its length and size the
>> destination buffer, then copies the complete status block. Firmware can
>> change the header between those operations. If the second header reports a
>> larger length, cper_estatus_check() can walk beyond the copied buffer.
>>
>> Recalculate the length after the full copy and reject records that are
>> shorter than the status header or larger than the supplied buffer.
> 
> Similar to earlier, I'm not convinced that defending against malicious firmware
> is really a problem we want to solve.  But if we do I'd check for a precise match
> not a 'did it fit.
> 
> 
> 
> 

Agreed. I can require the length after the full copy to match the 
previously validated length exactly. However, since this protects 
against malicious firmware, should I keep it in v9 or leave it out?

Regards,
Ahmed

>>
>> Fixes: e00a6e3392cb ("ACPI / APEI: Split ghes_read_estatus() to allow a peek at the CPER length")
>> Reported-by: sashiko-bot@kernel.org
>> Link: https://sashiko.dev/#/message/20260617141511.F13231F000E9%40smtp.kernel.org
>> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
>> ---
>>   drivers/acpi/apei/ghes.c | 14 ++++++++++++++
>>   1 file changed, 14 insertions(+)
>>
>> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
>> index 6344bfc15a50..d4ddf3c79216 100644
>> --- a/drivers/acpi/apei/ghes.c
>> +++ b/drivers/acpi/apei/ghes.c
>> @@ -421,7 +421,21 @@ static int __ghes_read_estatus(struct acpi_hest_generic_status *estatus,
>>   			       u64 buf_paddr, enum fixed_addresses fixmap_idx,
>>   			       size_t buf_len)
>>   {
>> +	u32 len;
>> +
>>   	ghes_copy_tofrom_phys(estatus, buf_paddr, buf_len, 1, fixmap_idx);
>> +
>> +	len = cper_estatus_len(estatus);
>> +	if (len < sizeof(*estatus)) {
>> +		pr_warn_ratelimited(FW_WARN GHES_PFX "Truncated error status block!\n");
>> +		return -EIO;
>> +	}
>> +
>> +	if (len > buf_len) {
>> +		pr_warn_ratelimited(FW_WARN GHES_PFX "Invalid error status block length!\n");
>> +		return -EIO;
>> +	}
>> +
>>   	if (cper_estatus_check(estatus)) {
>>   		pr_warn_ratelimited(FW_WARN GHES_PFX
>>   				    "Failed to read error status block!\n");
>>
> 


