Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0426A606A691
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JcR0aoe0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzmj0xTNz30VF;
	Fri, 11 Dec 2026 17:14:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969653;
	cv=pass; b=Nv0qBoSXUYgEryroEdQ2xCSSQQWJrnRZT9j1yUZxTOVhiAEOXzfPwvRKrlZR4z97WXVTS+CpM+OgbCW5y8lFErLkmvlU/iez7huxJ00uSXCUojLTm12JjVhRouOwsRkHzW0RXa9gSZ/sS9LW+x9JyXTvzxnNTL7EvVnyOrmfYenXxI2LP+fVDcU+ryCninmx1ypCABPgIli6d9EzqgKbGsypFjNyFxDULdQqVDls5MD5l9jSzxDnJrUOEPHHT+F8OPRyqQJaHKseiE/l8OQcmxrRdxKzLQ6VYCfgb5mb2vruzT3uKppLKhMGyIs8WoAIh+bHvLwoVH1AdY0v90YCYA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969653; c=relaxed/relaxed;
	bh=dsasEokXe5nN7qOs+Pl+kwCpAlczXU78rGYL5IfjgDc=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=D5vv/SF/K0jDFSo06kRKzagYF8sthCxy7NsDx5oLlgnPoKLFI5u3e49rsI6MiY30/omTwG2yuJRr0xbYTnuMK0/U/UlbRGS87RGk8lRr975vJhhUIpjQENVnQFZ10EUnnUZJjeUT7aYkC7rIvZjixC0g1iPbZkqIdi/zIoy8g8YML3FrkRU49LGuuxrBPqxny8uTg59EV7+/gmyRP2t6hAZ3jGvFFcTqchTNOXCZdUY0K3ZrzmjAn5/mBnqHfAanRtZxaWdUzSVmi9P7bFhAnR0iz3zVekVRhD5Pf2N/s2TQJuxumk0m5ytYZSEC6GP9D8RVddrB5/go85V2W6nq+w==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JcR0aoe0; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JcR0aoe0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzmh0fQBz30TQ
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:14:12 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pjDvENZwn2FofUrTZ745QTD5N8IbGatEhF+JzVakMTJY5Sx0NZqzGouuurBotH52dkEQ9Ad3agYCD/5cxbx/QESq/d7JnPqwyputmO1P3Ydmd+K61AP9zUlm4MqvFOWdziMMjkzpK6K7PbVZQbDKvikxmCOzXRMWN8Z/Ca+co6N3HkJZmyh5iSr3ge7rfQRVxC7+LhvW8DgH68wpO/9C2QRJRvkzmkDXWlfeyzzwtImCW9inFjHfgJ+/8CwVuqURCZpgpacvdDiJea93FriWSQ+MTK2YncSsW2KONmf8wGsv6cPXdIvQHGTvxSHzys8Dh87uAYpX6kT9AMb5YpAGmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dsasEokXe5nN7qOs+Pl+kwCpAlczXU78rGYL5IfjgDc=;
 b=lZtD1kw8cMtTX1NDmSt6ih+jihEA80WSnQ5/KEUxKAxIm67RrLWXGpenx0mqB4wwDtSNqiFDMq23aOz2E1YuFJiX+pVjP9ffcfsqe1at9tks4HuJMwCPRAw90xgSeeo81ohujrDxt2coTs+jcqhWy9cmJ4NHVEp5vq0THfH3uumqFNibgHxabvpEoUQUQjC9pCWxdPUpztSbJNyTenWOAHYDLVhcaFcRPdF2Znyh70ISCGXMuxirudka4IZ6Iz3EWdjYcHIyLdbS2u5vIdpAQChhV5CR2aNbxknoJh+XgVTr4Z3kEkxJph1HKBekyogyJcvNXKk9PaPEDYVqhhAvUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dsasEokXe5nN7qOs+Pl+kwCpAlczXU78rGYL5IfjgDc=;
 b=JcR0aoe0jsxj19tuMqPgFVAwVpqmFwTsvgljgrqUxSkUe12O6hj8fSuDE4eNoTkwQ2+5QlRQ+j4aPS5GEaoAGSwBcfLAuZBLeMBlsZR6j0sVkieMQyVeXwT39l4dD3t6x9q4LcqyfM2J+38ZFKzyCxsDIPKEieHfX28k3LwsOgslok5tg7Ht2+a0lZ/bW1taCTdJAcR8X62PMVxJN+WCozCvG0CedHt7Fv/rymkpSDPENfSDB4+58bAF8nL/Vu5cA/XNp1wFp0ti3HmhXe97DgTFscVYbhbZN0kKsm8A1PvG6LR8IFkValsSxCvfLGvW0wL/2JTen1/9cmWxBi4BdQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AS8PR04MB9093.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:13:55 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:13:53 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	chleroy@kernel.org,
	richardcochran@gmail.com,
	andrew+netdev@lunn.ch
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 net-next 08/14] net: enetc: add generic ntmp_add_entry_by_id() helper
Date: Fri, 11 Dec 2026 14:18:10 +0800
Message-Id: <20261211061817.597311-9-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0039.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::9) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AS8PR04MB9093:EE_
X-MS-PublicTrafficType: Email
client-request-id: 897dbfaf-c6bd-4eb9-bbe9-cc2b1fc6ea4c
request-id: d1f1fdb2-4a0d-4d41-bd9c-08df574dee65
X-MS-Office365-Filtering-Correlation-Id: d1f1fdb2-4a0d-4d41-bd9c-08df574dee65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|7416014|376014|23010399003|366016|11063799006|56012099006|6133799003|18002099003|22082099003|261026140227099003|261021130227099003|261021135927099003|261021123027099003|261026130827099003|261102123227099003|261026121527099003|921020|261102130727099003|261021121427099003|261022075727099003|10067099003|261022115727099003|261022105027099003|261022113327099003|261028144727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	SSgCYTtMGmNo/jtzxLsinIPuVUDXpqi+HKTtkHjrXCt4veNiV+8HfHlM+xD3DfXetFn3u2xR86DDVpau3MXkE9REYkKpS9EBq7flxgCH3FwxVKCOQnyPhlFB84+sNEBYCBh5ZRRwn0bwIR2Lk0/kzVj+e1VwY+f9xh/UpMcZ/gTqpZeDTFG4iXpxsZU++dwnzvtF4LVzeNhDLlRSkgsLQs5fLT0vbwztlmqwU7APB2n7k/Ls4LWMxZY0uaEU6HRiMEc7H/UHCDP8VIKBjNvTfHVo9MVRl54wNDIBv6OQezN9lfXT/yLHjk80TwfcBQ7EaTZy9QiINle77o0W8a46MxIYw5cAkD6rxYzd7jCXZUmZMmzUzJgUKpAvnb5IpLfkV7HDOmKpCYC77JwIjBg9NbPBS85WE6zZGfF5gZWLFKoFcQdNZB4KyvK8FUPnSHX5jbAyMefH0eFWmS3b49v22Ge2zAZaXKTAYqdpjVGzgEQ3CKOh8JBKLdy9rEiIU0bJEO2X2JeIaD4Sn3VQLrJQerFkvelMfgE6p8ojpYVwP/GUXIpU6+R0gj3QY7EgZi6rO0VZce/AV7XxFfERvT5+dDIz9VbCjKIZDmFx8R2Hpcj9JtXwSB9Y2md6IUcC36khwwlzCrAZD38DFSCB4sXrhLWv/8yyCCE5cM4RngJ8UwK0WlJhw78pN0NbPsNoGAwnMzhGBbTc5cYSc9JaBpGfuQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(376014)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261026140227099003)(261021130227099003)(261021135927099003)(261021123027099003)(261026130827099003)(261102123227099003)(261026121527099003)(921020)(261102130727099003)(261021121427099003)(261022075727099003)(10067099003)(261022115727099003)(261022105027099003)(261022113327099003)(261028144727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4XIa09SLNCTvuQH49CklMs2UQ2OqfotKiJ7Uk3NnCllGFXOXAVUtBWfBgT7r?=
 =?us-ascii?Q?U3rtQuIev9eW6JlQQqVw86zTVUFOirJH1pA+4d590yuRB25S3tt46RaZPDIY?=
 =?us-ascii?Q?6fPl6OvKJVmGX7UBnZ7YxnPoNch2vkXX4tv6PLn/wa5HLRFmEMc6sO69Xk9U?=
 =?us-ascii?Q?0IevSNIZMvwsgemEpzR+P/HPD1JJCX0kQ312Eqze3aTPuelaLSILoajTO14Z?=
 =?us-ascii?Q?6E42svOWDtrAhMzvDzbMQmOZgCdPhJjhaUYzwNzhoOKFNl6Tq0aRz8fnSEkQ?=
 =?us-ascii?Q?xvcXPjgk6IBBIYxPV32gyFjVGPKlEGDnqT/Bz4ZzIv8SnAgSPhMkNceJYOYZ?=
 =?us-ascii?Q?2SN1Wj5mLJZCznCyBYGCV1LWdYL3liiBKv1vTh98RdwgbgBbCvEcfoyEFb6X?=
 =?us-ascii?Q?/gUa4NLXqcMt6+SHfK08o9d7XTsetrlLTsAPeSMs2nU/OZe29dzr1eRKfFP3?=
 =?us-ascii?Q?4eJa4HxuOeddLUwEPWerhhEqyXO7pY1+Xkr9eXQyPgzbAiZANa0ANoY14Otx?=
 =?us-ascii?Q?ibPglMCiY8pS2Xkmor/CzYy4goVrTt92BLJYPc79yrK66/Rkb94kK/5VPMIa?=
 =?us-ascii?Q?hiFo5WESUbxMGrHc2zeOHThfmfHPVouw2q4J/s6S2doNwzkbc33V4mJJloHF?=
 =?us-ascii?Q?RixFReT4GbKBGOIa4YvyMcUPWar2AtO/U9F2wSAIcoklUYq846t8xBSBKx8G?=
 =?us-ascii?Q?QNQoM3FnZXZDbY08aNirxFZNs9PPnbntvLj/zS0zRxrGnbBju7TpIx6Pbs3/?=
 =?us-ascii?Q?J1kp4cuv6hSVGd3B8WCrkSa6RfLJjU2FRFbVCirbpNm/BbJICgE7GIsfj/Ez?=
 =?us-ascii?Q?mH073F8Atz3t7pdRbrKoqWwYlE6Qju7I0Vqm+fNjPYWUEeXHGXw3J8Tl89zn?=
 =?us-ascii?Q?18qLvnBf6TgsZ2Vh6RvBR1pUM7K3RPzX7TlIcJVYEhh+OLCR5UeuYrw/U9FA?=
 =?us-ascii?Q?Cd5/yFzJgLILe82ZScY2yZ2obhL2CeHXsPbh69dHkocwCJ3Uax52ztLER4v1?=
 =?us-ascii?Q?3E4jJEedFE3uYBufYhCS3U0ILu9QkKgQLQeapFi0r0Rq0Ezx23fgaEpUAVdX?=
 =?us-ascii?Q?GhC+bvlV60bJmKYPMve6Q1Jy3QR9MlgiQIfZUYAv5vwG26/mlzPJDYcqA4PF?=
 =?us-ascii?Q?yJ7cgBXWAHyw7LuirLKUYHRYJhcEa/2+t8XKihV1zSf7fruDkt3IGV/DF/iV?=
 =?us-ascii?Q?A28rE0bctu4RvDISJ+k+UclxMCafclcwM+26Yo0mmt8MBwR1gEboZf++vkll?=
 =?us-ascii?Q?Skfq5PSRWTKbUs5J8VprJm2qDhBbzmFhrlPTdUoINDfE2LriF6iNcRh96Q2K?=
 =?us-ascii?Q?atkfqTqPYyQLho8qmmL/+S8t45nH+YkQVxNd26CYdtemOGI6wzVCEE2mHWYC?=
 =?us-ascii?Q?dq5/LXpdhi7WlTmQhBal290UrMKFu9mlbc71xRGdQxDVV0o0xkxO1+3FsRwi?=
 =?us-ascii?Q?w9dMVUVAUgIrXdNyVblW7pMypqXYyz7fwlWsrzY9hgh6Xb6nzec5FYcaggjY?=
 =?us-ascii?Q?vWDmjKZP//LrKnTli1JQM5O+yatc3V7rZQZhrKurota5OR6iZYNbRjZXNEoL?=
 =?us-ascii?Q?6FZd2w4GtI/APSCWlbCaCjva3sv6CWJj79XaxAD+qzB9UDyBRLiO4mzjQTSB?=
 =?us-ascii?Q?AW9V2vYA1hlA4eKqktG2LlxNPIUadzn3Im5dJQmD+ofjp17ToOUWDUXUWKMR?=
 =?us-ascii?Q?vBZ+UTxLNJdsuYlkzEuVu3y3MXh0T47tFWV7t9VVFJraJpdDoYAvaKUMnQBb?=
 =?us-ascii?Q?UG68wlAyZz8kAROOkveu+vKNtehsdPxBfsKYPUXJiVF+a1BUGHqc?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1f1fdb2-4a0d-4d41-bd9c-08df574dee65
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:53.5387
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P03ThG2N03iU2/Jh3QnVV+4bSLqkAEH3ypdeFI/c1u9krzko2NgOP+1wk+FF8L/lQ3cv8bqlAK1hYeQ9oGcZ+sWoKmX2oRTQd7EBl4FrHxZzx1FzJ4OR48b7SPbS/ytz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9093
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Some NTMP tables have their entry IDs allocated by software, and adding
a new entry to them follows the same logic: look up the table ops,
allocate the request buffer, fill the common request data and header,
then issue the add command over a CBDR. Adding such a table today means
duplicating this boilerplate.

Introduce ntmp_add_entry_by_id() to factor out this common logic, along
with ntmp_table_ops() to select the table ops by table ID. The update
actions are passed in so callers can request the needed element updates.

Convert the MAFT and ETT add paths to use the new helper. More tables
will reuse it later.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 185 +++++++++++---------
 include/linux/fsl/ntmp.h                    |   3 +-
 2 files changed, 100 insertions(+), 88 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 1a33d88a94876..ddb97f6009e51 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -640,6 +640,76 @@ static const struct ntmp_tbl_ops *ntmp_get_bpt_ops(u8 version)
 	}
 }
 
+static const struct ntmp_tbl_ops *ntmp_table_ops(int tbl_id, u8 version)
+{
+	switch (tbl_id) {
+	case NTMP_MAFT_ID:
+		return ntmp_get_maft_ops(version);
+	case NTMP_IPFT_ID:
+		return ntmp_get_ipft_ops(version);
+	case NTMP_FDBT_ID:
+		return ntmp_get_fdbt_ops(version);
+	case NTMP_VFT_ID:
+		return ntmp_get_vft_ops(version);
+	case NTMP_ETT_ID:
+		return ntmp_get_ett_ops(version);
+	case NTMP_BPT_ID:
+		return ntmp_get_bpt_ops(version);
+	default:
+		return NULL;
+	}
+}
+
+/**
+ * ntmp_add_entry_by_id - add a new entry to a table whose entry ID is
+ * allocated by software
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the software-allocated entry ID
+ * @entry: the logical entry data to be packed into the request buffer
+ * @ua: update actions applied to the entry, 0 if none
+ *
+ * A generic helper for tables that add a new entry with a software-allocated
+ * entry ID. It looks up the table ops for the current version, allocates the
+ * request buffer, packs the entry data and issues the add command over a CBDR.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
+				u32 entry_id, const void *entry, u16 ua)
+{
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
+	union netc_cbd cbd;
+	void *buf;
+	int err;
+
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
+
+	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
+	ops->pack(entry, buf, NTMP_AM_ENTRY_ID);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(ops->req_ua_len, 0),
+			      tbl_id, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
+			ntmp_table_name(tbl_id), entry_id, ERR_PTR(err));
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -714,41 +784,11 @@ static int ntmp_query_entry_by_id(struct netc_cbdr *cbdr, int tbl_id,
 	return 0;
 }
 
-int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry)
+int ntmp_maft_add_entry(struct ntmp_user *user,
+			const struct maft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_MAFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	union netc_cbd cbd;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_maft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->req_ua_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	/* Set mac address filter table request data buffer */
-	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
-	ops->pack(entry, buf, 0);
-
-	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_MAFT_ID, NTMP_CMD_ADD, NTMP_AM_ENTRY_ID);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	if (err)
-		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_MAFT_ID), entry->entry_id,
-			ERR_PTR(err));
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_add_entry_by_id(user, NTMP_MAFT_ID, entry->entry_id,
+				    (const void *)entry, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_add_entry);
 
@@ -1460,17 +1500,32 @@ int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid)
 EXPORT_SYMBOL_GPL(ntmp_vft_delete_entry);
 
 /**
- * ntmp_ett_set_entry - add a new entry to the egress treatment table or
- * update the configuration element data of the specified entry
+ * ntmp_ett_add_entry - add a new entry to the egress treatment table
  * @user: target ntmp_user struct
- * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @entry: the entry data, entry->entry_id selects the entry and the
+ * @entry: the entry data, entry->entry_id is the entry ID and the
  * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
-			      const struct ett_entry_data *entry)
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry)
+{
+	return ntmp_add_entry_by_id(user, NTMP_ETT_ID, entry->entry_id,
+				    (const void *)entry, NTMP_GEN_UA_CFGEU);
+}
+EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
+
+/**
+ * ntmp_ett_update_entry - update the configuration element data of the
+ * specified entry
+ * @user: target ntmp_user struct
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the new values
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry)
 {
 	u8 version = user->tbl_ver[NTMP_ETT_ID];
 	const struct ntmp_tbl_ops *ops;
@@ -1480,9 +1535,6 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
 	void *buf;
 	int err;
 
-	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
-		return -EINVAL;
-
 	ops = ntmp_get_ett_ops(version);
 	if (!ops)
 		return -EOPNOTSUPP;
@@ -1499,59 +1551,18 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
-			      NTMP_ETT_ID, cmd, NTMP_AM_ENTRY_ID);
+			      NTMP_ETT_ID, NTMP_CMD_UPDATE, NTMP_AM_ENTRY_ID);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
-}
-
-/**
- * ntmp_ett_add_entry - add a new entry to the egress treatment table
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->entry_id is the entry ID and the
- * configuration element data provides the values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_ett_add_entry(struct ntmp_user *user,
-		       const struct ett_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_ett_set_entry(user, NTMP_CMD_ADD, entry);
-	if (err)
-		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
-			ERR_PTR(err));
-
-	return err;
-}
-EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
-
-/**
- * ntmp_ett_update_entry - update the configuration element data of the
- * specified entry
- * @user: target ntmp_user struct
- * @entry: the entry data, entry->entry_id selects the entry and the
- * configuration element data provides the new values
- *
- * Return: 0 on success, otherwise a negative error code
- */
-int ntmp_ett_update_entry(struct ntmp_user *user,
-			  const struct ett_entry_data *entry)
-{
-	int err;
-
-	err = ntmp_ett_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
 			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
 			ERR_PTR(err));
 
+	ntmp_unlock_cbdr(cbdr);
+
 	return err;
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 267e29ec90336..ec5fb48b90fe8 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -286,7 +286,8 @@ u32 ntmp_lookup_free_eid(unsigned long *bitmap, u32 size);
 void ntmp_clear_eid_bitmap(unsigned long *bitmap, u32 entry_id);
 
 /* NTMP APIs */
-int ntmp_maft_add_entry(struct ntmp_user *user, struct maft_entry_data *entry);
+int ntmp_maft_add_entry(struct ntmp_user *user,
+			const struct maft_entry_data *entry);
 int ntmp_maft_query_entry(struct ntmp_user *user,
 			  struct maft_entry_data *entry);
 int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id);
-- 
2.34.1


