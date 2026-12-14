Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28253606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 15:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=YHojmPQi;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=YHojmPQi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp4826F3qz2xlw;
	Tue, 15 Dec 2026 02:38:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain="microsoft.com:microsoft.com"
ARC-Seal: i=3; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797262690;
	cv=pass; b=c3ZBnb7PGfdn8DaEfYgwhUseVEJDcDFnM8HHXWXCZUnA9cw8O1DVrumBlQQu6If12ZSnI9Zt3NcMEWf2eUBD1g83ii1hmP7YpZp6561Ds5CWJHM70OBPn2aCoCEiswClLXqmhvlof+YRfGQLEcj/Gvip5c6T0QudYW+Qi2ihGkuOFxK3LTPAKtcEkJfZR2+ylj7u9i/bKIul8LxQT5+kBUlMCG+2nPKU7o5UZCtqkSjIB6MAoGkyFHV5eI7pbhiyfKagDsKFnuW8db2vtib+2fLFm5/1U/E7K20n2hGJNHZ/9I5BslPBJoNGhHYIFbvtO4QYxTUcKGnI/tXxv/kjgQ==
ARC-Message-Signature: i=3; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797262690; c=relaxed/relaxed;
	bh=Qv3hDEmW65/S+qzCmgPB6AJ4OXpQ/0PLYBgZ3NOwMJY=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=XD8cRLB0uQ5IpXZJl290DEl9z1FkPZ9JA1Vdc2QyrEVFmS3n97bsSeV7OB6cXEsqP697R4d5JKt6D8rm6rHO/NMJ+JPhpGoi/0Me2LEhPHVV38VMJoQU//Oj1B8/bdeUfHDvcG2fbhwWeUuglfBPa/zQIlZ0NFr5eSJlYZTL/5jejbci9pyESPLgE4roHGgGUY8D9/Vn6kOuEm6j8uVioXEzCCN0SJyf2MMth7wd0ZyrcM+l9eaPKc30+rMWtVGUahOo3LLQKjMLKzSVa2U2NGjhG55XqZ2vUFjm4ryouLjIsbloL+vX1p04r/Zp7FXbjET6QfpJXgrpLk1il4WI8w==
ARC-Authentication-Results: i=3; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com; dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=YHojmPQi; dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=YHojmPQi; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org) smtp.mailfrom=arm.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=YHojmPQi;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=YHojmPQi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=arm.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=ahmed.tiba@arm.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp4813n9vz2xKv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 02:38:09 +1100 (AEDT)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=R7WfJknBaVDfPl9L1EdTtNt1i04DTMVZ6O9BJfks6wVVrJog6R0dCygO/GrizkYgav56zYFx4aWFnE63bw0bBnhMhcoRqN6YOyxS39aK6ShkZAPqviDE7RgaVjzellWw5WnkIW8/8logZExK2XiU7NlJ/vGS6bG0HMrpJ10DXUPVsiNd76Ti7PXRTWyHjw6+VsJ4Wu8/gR5CI1TmwjtiessZ4S7PQz6+eBYdfAke/idxAPMPbBTlMgBoLlVGuTRGa9Agv8iumVNgmHWgTj2wOhq/HkKJlkZUGkpCsUaiauQbTkuvRKm3NF02BGJhNnC29+CQtT6+UtYLmpf1E67gdA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qv3hDEmW65/S+qzCmgPB6AJ4OXpQ/0PLYBgZ3NOwMJY=;
 b=cBMIInWWKR9D/NFt+1JtnFU/aAUqaHimjZXr76dS/PupJ//saz6bAa2x9ikcPQIaBChPe+T7x4EytaZfCPbajUsDWNhIC9voGA17tJOyV3YZNsyfJsH5E5QlQnJEzqCeCwsAfwGPZouZU9y/pAnmL94wkwLA/zffV8Rh9HAvNrW8ucZe2r0Hg77aqnmHkDgpedidZDZVrIWRn5kQA6LssmkM5gonfL7jMkOO1ykaT1i3TGXkV+BPKs1d07bYgL74F+IhmCYOT0RHwfKx5CGO778DXQBaj0u8It5MJs3GJB7DIVeahARCPCncEERWbTdB3bd8HvJ/6R6CyPmHJTOkjw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qv3hDEmW65/S+qzCmgPB6AJ4OXpQ/0PLYBgZ3NOwMJY=;
 b=YHojmPQiqFfs4nn4GBMcC2K41Cx8q3r2H4nK7IgDDB1KWl8Hc8sF5q/xGmOqh9LN0YYzdsE1rh6sK3pZ4ikD6SFWoxJDmR/JwDbEgYr1DWqASkEcoLep8GXg0Zs6ZkhwkwAtMNtV3s0fsYZsOcVgcPD9Kv089HVUDHnoNP9mYBw=
Received: from DUZPR01CA0221.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b4::28) by VE1PR08MB5726.eurprd08.prod.outlook.com
 (2603:10a6:800:1b2::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 15:37:50 +0000
Received: from DB1PEPF000509F9.eurprd02.prod.outlook.com
 (2603:10a6:10:4b4:cafe::7f) by DUZPR01CA0221.outlook.office365.com
 (2603:10a6:10:4b4::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:37:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509F9.mail.protection.outlook.com (10.167.242.155) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 15:37:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iMRl9Bi4FhrG+Qr0RZs43aeKYisXOSQwwlkoDyvdnNDpgVXpvris24VgUu7ICueXy1jWqRr+vTeba5YOJNP29bCzvcIZb/ExjQSVIZ0jArPbXMA6oUW+fN4+IhMwR+HO5lPDGkJpDka8HbCy/+Nw5yZ1Q9gmFgcxmkgyW5ZW3QLe50DO0A7/idsZ/I/YatUgqCbDIZcwKraU+czjAmVM7Kd6GTKLbaOiB64x5m4HT+I0qmdWjcmCol+Nm5jldwlX0Qawo4bEZbLuLv50j6RXW/FqyxEAvD0FHpKIDNYkUqRl2yiRdyva4f8ed6Z45vfLB050TC9jxfQV4+7GbG0vDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qv3hDEmW65/S+qzCmgPB6AJ4OXpQ/0PLYBgZ3NOwMJY=;
 b=gBILCilGNK1Yp59cUvsNC4GCm32VDFnbniPXlj/9/NTVKD/IlV2V04CztvPrLK+D/wSMYo2X0ff48pfHqoW68zJ5OdD0xdG4ry7B0ug4cxcBF/y008qnLGVjEBzvV4TwaDR01DaZIhxrmsq4rAXAwZAJyAsmBY000N4W65W5aahlhmTvfB9uzACaAuX75kHIKjy+jFs6pmP9fE96ViAn5+WQuFt9F5Jt8H/gIkDUU5UR0lHbTRsDi4Juq0R6qTD6oxVCqYP0c9jvH1pwDfAulVoU4HQ0SQK44BCLC5i2IS2cWwrLFdjQLCSgE9M5oMeW5gcPNJhliDhOeW+nJJJ77g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qv3hDEmW65/S+qzCmgPB6AJ4OXpQ/0PLYBgZ3NOwMJY=;
 b=YHojmPQiqFfs4nn4GBMcC2K41Cx8q3r2H4nK7IgDDB1KWl8Hc8sF5q/xGmOqh9LN0YYzdsE1rh6sK3pZ4ikD6SFWoxJDmR/JwDbEgYr1DWqASkEcoLep8GXg0Zs6ZkhwkwAtMNtV3s0fsYZsOcVgcPD9Kv089HVUDHnoNP9mYBw=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from VI0PR08MB11823.eurprd08.prod.outlook.com (2603:10a6:800:324::5)
 by PA1PR08MB501988.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:37:16 +0000
Received: from VI0PR08MB11823.eurprd08.prod.outlook.com
 ([fe80::694c:3790:be1a:8ddd]) by VI0PR08MB11823.eurprd08.prod.outlook.com
 ([fe80::694c:3790:be1a:8ddd%4]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 15:37:16 +0000
Message-ID: <23c886fe-b540-4ca8-a2c7-01386b6d7a88@arm.com>
Date: Mon, 14 Dec 2026 15:37:12 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 05/22] ACPI: APEI: GHES: apply read-acknowledge masks
 directly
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
 <20261203-topics-ahmtib01-ras_ffh_arm_internal_review-v8-5-157aac88560b@arm.com>
 <20261210004139.48a9fa7f@jic23-hlaptop>
Content-Language: en-GB
From: Ahmed Tiba <ahmed.tiba@arm.com>
In-Reply-To: <20261210004139.48a9fa7f@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PAWP194CA0010.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:102:4c5::13) To VI0PR08MB11823.eurprd08.prod.outlook.com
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
	VI0PR08MB11823:EE_|PA1PR08MB501988:EE_|DB1PEPF000509F9:EE_|VE1PR08MB5726:EE_
client-request-id: 42d15828-3347-4f53-bedc-043c250b9bb0
request-id: 961de201-421d-40b0-08ae-08df59f82168
X-MS-Office365-Filtering-Correlation-Id: d899ebcb-8c4e-4571-cec0-08df59f835ec
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|56012099006|4143699003|5023799004|11063799006|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 zyoafOtr9aXXwcVQ4CPjq/TdjDPtRR7Bzcv5ypsUdy2KduXv8OMrvCvxmEeIlL6W160QWfATLVQ1hjW1b9SppAMxemYenrUaHfVI8SUqeqyrt5Y7Fm+JYmR08B7Xt8JYtjnvcyk2qU5Ci2m+Gw9hFl0WWzrWMqcOgJv2e9rac542jL12b4g2oHD93PxBvXpEA9kb8ln9Xbvh0KHXIaDSMhV34MHbUMjt/hLnM8bi5JIL35R33PAq+4SV9Yj6C20r4opIRGaENrC9CfR1z0+vRRATBWbXUttrwE3BCZUu6k6NdT+6FmWRsalm0C+h97a68ktDp/19FoQ5DbS+K5Q3jv2axpaRyGRxvaZWaMUmf4bEaHQz/MoHw0nKPWWOepUm8dPSS1v6qy/MT158oLnIx+Tmh9OG3+Z9DAgg8Qzk8GOznXk+wP2zyfA/xCzSEDK99Uw578H805xfr3IkDBCOLOhhGC+aMOskDTs8rEipPWzHWecAoeO7BxaLS2parOY4/LCb/UldXgb49M/+6Z1IsmFaAsGNO1qvHhVXHAffpn5okWrMEdUdfpr79BLbvxMvCaAMclJLsbdvU2CxrvF5WhHCcvoXoE1yu9iBATwsiDQ=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(5023799004)(11063799006)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 bro10xIW/CXDGZ5OevxTP6xvh6lRs9yZyrTJar4obM6sYMFWFtqpemYlEgsDFXNt3eeKargRY0q1bZ8w4b0RjHqwU5i0cDx3UJnGPrH+6CHIpxl4J9beeaRf91CciKxLLDgKVOceaJcV+r9LWCc/gCa7lw86f4JMo+q1MgwnNIDnzH7j8ewespb1p+9SRbwVxLF7Qqo7DjBsrblPelzjoAmZsu6xdxPM9wjHfFAx+7qVhm9C4YDKvNAW+oyH7EJPaphIJlUaCTorv1AQa0OPPnvdf0BVXkf6NWPaoppq3BKb17IJ18ykqazlrouekr5Da7lZ6y3d60ffdMvWsl6ZYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR08MB501988
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509F9.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	961de201-421d-40b0-08ae-08df59f82168
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|82310400026|36860700016|23010399003|1800799024|376014|35042699022|7416014|56012099006|11063799006|5023799004|4143699003|13003099007|22082099003|18002099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2LQCxbDSDYOgcdgWTeSnaI5Y4M30sLGUuNGEDBmIhe7WNd88t3QrKESBl3Xa9Sr8qypgAYhSruxyBQkGK6xNvu5uxon90AaxmMhwdZBDqT0H+p/QavG7fCdusOiZja2WeDp02LOyOo0eVZUMxQwb756a1U90DVcNrIpA1pDurpd9TQshPrQYfnnftDAWuTz/iY0YrFSU82xHRi9nGCoeUwoYDXRk3vDK9mECdzqol3Z98v080NPfmHM4fHZRBrPX5ynEDfc+AuXBLPNsoTKU5cfi6WMEbxJsiJIJGeh6lvI7hZ8ATkljvUHewZkkDZHnLeXEyKHpiPws/VfTFwyrm3uqeciHA/uu9rA3BlIIMlW3/+sYCDnzD8HkcqTQkGHBf52plTjSHd3grkpuzj4SKjDHbIQZB9vUEd64HGwvaDtB750wgBt0a63OrxK3HS1ybq9K11OujMP/o6iRkpd+S/ijNzshlRwpNL36Dh06+ZNw29AfxO9RlBD/SNOkAxf0yxtXkcBZRJAW66a79AhQu3pkoTR0b9proCSfLmRzO03NFwhKbCBVddT0FFBIZJJy3XNToZyj4XG2YRKKNhWjacaQp4PsXjsWvCM1wXBUziHjGu0QGAfY2gn4Tt4/bT+w6MO6YHypVX8y4wlrXN3t6Q==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(14060799003)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(35042699022)(7416014)(56012099006)(11063799006)(5023799004)(4143699003)(13003099007)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RxUTJLKKhoiG2aSvY/KzTxt4xUgOX73GxxpVBLxr6EawvzrWwwflFi9JmT2mGCcsvW0V4a6Vj0QWNDOTiyWwhe7g47e2vJgudefJuFg/44za/SdZGKVzmhhPc2jBb5edjPni1oeF000Wqxar3CdQVW85U72IrR5u+49jLBuxDEVZRNtXm+WBDJ4a57SNBTYltckdMNaA77WSsuv7i0waC2TQsZPKhK8zvkjAbSoyb7rkyyUGajW+YHmqBrdTF23kXKQfLbJ1INnBCq1hKWEmAXSVsYicWm+xqODotDHFVTnBsNnmtXQM44S74jgwc5A1Ei64CuQkQnaTXykh5C3TMjVaRi+gglhBxfw/ZBz0LDPU0fcd1hMSYP9BWmS19PRHmJiYSQvyCOpHHjLOvdtEBjyDB+D/jwxvpXv6G4nQRcI4tK60vRI/tptqbdjsbdbH
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:37:50.0655
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d899ebcb-8c4e-4571-cec0-08df59f835ec
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5726
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 00:41, Jonathan Cameron wrote:
> On Thu, 03 Dec 2026 13:40:10 +0000
> Ahmed Tiba <ahmed.tiba@arm.com> wrote:
> 
>> apei_read() and apei_write() operate on the value described by the Generic
>> Address Structure and already account for its bit offset.
> 
> I agreed with the sashiko review, those calls don't account for bit offset.
> They paper over a few corner cases using a check on it being 0 (along with
> a load of other symptoms of broken firmware) but nothing beyond that.
> 
> I suspect that we only don't have a problem here as all firmware is
> setting bit_offset == 0 but if they weren't then fixing this is likely
> to cause regressions.
> 
> I'm not sure what we should do here...
> 
> Rafael / others:  Any thoughts on how this should be working?
> 
> Jonathan
> 
> 
> 

Given the possible firmware compatibility concerns, would it be 
preferable to drop this patch leave the bit-offset handling for Rafael 
and the other ACPI maintainers to address separately?

Regards,
Ahmed

>> Shifting the
>> GHESv2 Read Ack Preserve and Write masks by that offset a second time can
>> modify the wrong bits and fail to acknowledge an error source.
>>
>> Apply the firmware-provided masks directly to the value returned by
>> apei_read().
>>
>> Reported-by: sashiko-bot@kernel.org
>> Link: https://sashiko.dev/#/message/20260617141511.F13231F000E9%40smtp.kernel.org
>> Signed-off-by: Ahmed Tiba <ahmed.tiba@arm.com>
>> ---
>>   drivers/acpi/apei/ghes.c | 4 ++--
>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
>> index dd3a698990e2..6344bfc15a50 100644
>> --- a/drivers/acpi/apei/ghes.c
>> +++ b/drivers/acpi/apei/ghes.c
>> @@ -260,8 +260,8 @@ static void ghes_ack_error(struct acpi_hest_generic_v2 *gv2)
>>   	if (rc)
>>   		return;
>>   
>> -	val &= gv2->read_ack_preserve << gv2->read_ack_register.bit_offset;
>> -	val |= gv2->read_ack_write    << gv2->read_ack_register.bit_offset;
>> +	val &= gv2->read_ack_preserve;
>> +	val |= gv2->read_ack_write;
>>   
>>   	apei_write(val, &gv2->read_ack_register);
>>   }
>>
> 


