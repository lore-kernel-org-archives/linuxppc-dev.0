Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8B1606A6AA
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 03:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hJERrrwg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrCDj4203z3bWX;
	Fri, 18 Dec 2026 14:04:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c207::3" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797563077;
	cv=pass; b=JJFfFxBGyLqv0VgrKouB8suo/ANjchn2L+AvFTF4GZQLEDs4yoWNeSdxIhyUMY44Srj2R2WNpSO5EH9xKU398lJHzv/g5oMxzKQhb0AnLHFpaaO9xjmRx8P6uPzUkqIyL35SQaGsHMqu4rWaeK3UdbnkOMg3eI9RA0VMgBVe6EUonq9DsG6RbBJTQ9NV1dSQU7kVbMJVCAfqmKqQt8uHhrZmXC5GsxROrUsAWCKy9tYVNMAT+4iopizwDqmCTVzWpd+7+2d2xei0k3/ZGoTEXH06LVedn2rwEIRETEaHRsFqq46FOhOjO9r7Dgplul3bdyoVp/Gxa1JW0QS87FoxDQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797563077; c=relaxed/relaxed;
	bh=AuSFZyLj+oT5T+Rms+W8VRtipRBE2a8QVXLyYWd7JZk=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Qmc8MGOqPlDnL2vGSYg9auAWcnsffPjjdwVt73pXoq11Pghn1ucJ8buZKXolTDfnueLzUlE7jgkYBwPIwVMzBxqHC3EoSdEErYkSwvXfdDE7j4V4qNZl0klyGTlZdDkSzQ7VfrraMx8sEN8B3vMpHWtqYUmuhXW8/m/+a45DwFjIs7cajlqNLplRVSLvOtJbvP7fn47igrhg/apOqtWqe13U3YchRtzGZ8jH4xHjLTpenoF3he2Ye3L1u9YmKyY7xKWpB34Dac/VS7Zt8a5jYtpO3DGyH48SSLsbJ37LVkfJljFdI+c0oqp6AGN2ywXhXOoueG+z+1qWYm0HLFes2Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hJERrrwg; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hJERrrwg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c207::3; helo=mrwpr03cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazlp170110003.outbound.protection.outlook.com [IPv6:2a01:111:f403:c207::3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrCDh476Wz3bWn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 14:04:36 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X3eVp+DxZGLcBGnGSC97oB3FjUXnlvs7MyO0mEhzS9Hr4pESgOHZr9CD3N07RI0O4ESf2zECcsQ7U0+2YdJ1UvXl5ldOHMMjxkVedA7lPYAEr1l3fTtk8IG5zypnVcsvf7aJa/dRHH8Lav6GD/78l/PAimCvYuagwXs0/BQN0oKRmestRgRIezENBdhB2h3a4LsUYgMaEv5+o1zeAo6C642Yc/ChNjK3WVcVEidIxF11dstKmkeGeVGaEpU461beongz9cWJm0dhUZDPtCeoJWSKKtUupf9hs0XIoBO4X2cy0xaA8UvXtCE2BVjyO4qJnCkynfwz4+xWH3xOmvJ9YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AuSFZyLj+oT5T+Rms+W8VRtipRBE2a8QVXLyYWd7JZk=;
 b=k8ZjTlxdniw8HcW4m9uqMnqJwZeCsjSJo3DIk+BUutwgpQ3lKsw3vWSuKZJjr6iSuc4lMyqtlvw5fFRKjyOxDTxVwlWW1pUAt5OKpTmWKfyoNkfLHHtF4n94XAjEjtUEzoqQ/Dms3hmCRQ3HGSd/ZgHxXchn89YaYuPZFfTQ4PXH0CGN1U64TDOttgi6IUotB7z7Q8Hly6ZDDAGiHxPS9lxzH4pEDQlXzzDfJ7oRMJdV52EOeyUGTXSdC10MeROnf2a4qX4OKt3RQN5R0KGKU3Qssu3ZhTgAbr6gx0JMVmsNWNycTL1tFK5YCDiqFJ5QqsZZzPP/5MX320Ci8yUuxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AuSFZyLj+oT5T+Rms+W8VRtipRBE2a8QVXLyYWd7JZk=;
 b=hJERrrwgW65xah+rtgrfeB0bqcB+wL5K32/2/OHJ+LYAlxkfX5TOCrpUWqz60rlZMvdtaov4iOdvryojcfU3EaM00q5D+kwqqEx0W1BIkcjMi1pWR+hMqzTxv2XIzBbAiz6qhrDKhdDY38sbA/DtkeuWlZ1v9uhqDZ3rJZJkQKpzyj8Tk2jbiW3kJ5eUUNlrCumpocdLjreGLMhMPFeuKJOK9TAR2rFc3a5pSC78svy9iha//cmbVv1H/ToavEmZKnV8+ZHwgVEOwLN4MCcFP7ZohaQ2E0tdfyMBdmTylacOqzXEfNJLq3QWHGoNJ8gR6LxIXkwOI4p+XETencAkPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by VI1PR04MB7151.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:18 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:18 +0000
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
Subject: [PATCH v5 net-next 06/14] net: enetc: decouple ETT logical config from hardware wire format
Date: Fri, 18 Dec 2026 11:08:33 +0800
Message-Id: <20261218030841.2664848-7-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI6PR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:4:285::7) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|VI1PR04MB7151:EE_
X-MS-PublicTrafficType: Email
client-request-id: 64d25ce1-c875-43a6-b470-4262807e1a84
request-id: c3486e6e-9665-4496-2de5-08df5cb39b22
X-MS-Office365-Filtering-Correlation-Id: c3486e6e-9665-4496-2de5-08df5cb39b22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|19092799006|23010399003|11063799006|921020|56012099006|22082099003|18002099003|6133799003|10067099003|261102130727099003|261021123027099003|261021121427099003|261028144727099003|261009223027099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	QVre7QJVMGQKawbzoR+EmXom+gijYXqgs5y9JifUzolfM5QhhnTXqx1phtJ6uCBQLhZsP0ThvAuUV7/DpmHJB45wdJEYhM+YPSOm7YLw3Mx7G0THMRlMFbDMPtlBuaBETZC5Eo8E2vCo0tc3DAyr9n+z0IQLwq/9gdv657mnETMyWMaD9DcU9r1fd3C8xLm5HjaQ9FuPeqwf/KKtUBEHFWqH64lq5lvrogohOx637vgKx2hwwvjIDFL1/eZNNGZRtgLEPLOABaQEbSRRlQ20noa95ZJBXDCmyvrl/xBZ75b48lsbr/eytLhUi6bP3kN+8MvToZvKW0nsHS1eUzOxExpiiMfxrN5VIH37ilYjP+XijRV58ngapsDrZWiGOVxW32YbQQqX+vLI2m3flFzw4eh0jLGc2uv9tC4nGMW0Uc/YM6MgzV/xiLIGHc+sOv6v2GXolQ+l8aKi4JhwhW3zCnPYJz7DsWBy+CRtP74BvjT002GgkRnKNuhsI18lysw9PF8grkdzwJRhqbA3k6yd3QO/C2/1iRoMRGLPgRmWdIKbYblTeVXYgmjHUQIPAQidyvS9h8PXWyroibqNoYeMujlUqKUS9ij4gK4EpG6MGow0fqLBl43KulcgZoVIIT5XZ299vrADBCFnMMbfpKXt1kI4VxLAfxi51OentDz4/Rznco60EZ2yQYyAUMZ50hUWie+3nPRdXJB2BLROt7L7uA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(19092799006)(23010399003)(11063799006)(921020)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261102130727099003)(261021123027099003)(261021121427099003)(261028144727099003)(261009223027099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YR6QO6hvVd5kfdXHwMVF/Jua/ZALQc5otpuQ9FZiZ+EKyOO3lzyaZ4mc/brO?=
 =?us-ascii?Q?2odQKdxHfJO4KAb12ekLt4qv+L22Cnz+x9kEoYBEMTUtxXbQOjsTgK41Cffh?=
 =?us-ascii?Q?N3FEMekxHRogx261GkCE6BTI5HbTm/UfKL1LnReN40OIlCnAtcY5QBTwm/GL?=
 =?us-ascii?Q?9GZSNsylGTP4bsmsNYI2nwEcbtXK1KAKcru3VWIbtAj2rqKxdrhXAx5ngvwm?=
 =?us-ascii?Q?yT2Q6DgzX8CDbJ+B0UhQjnRvzwMtdvPb37xRJyzOAodbKQwDzn27c0eZjfra?=
 =?us-ascii?Q?cfwny1TysE9AGdvIqYgdd9qSOC+Q6l7HayYlF5F/z7oXR1hkpjAPhC9TaCrj?=
 =?us-ascii?Q?mDHnA75I6M5e4ghJIE/ycIvrLvnghGDJYUkgJN7tcj2nORcj4bADiwOrfq7S?=
 =?us-ascii?Q?qLxiN7mDJx4iOXi/f/Uuv4EY5X0pR55mqgj+bzE9pXq6Z6WG9E1HoqqbE92g?=
 =?us-ascii?Q?jTwH3aLe2IMVn4f+a/6xCYmYJevFKNTSXG9FsA17nbEpYY92bl7CLuSJF2z8?=
 =?us-ascii?Q?R3uC43QdJWr9Xt3DGQcCJmTLCeAjSBnvNRElEQ+W4O1RwZtrYQBC5PPA/jjd?=
 =?us-ascii?Q?Z6IBUKnPSiLLdetyz+SNmj6aAdDMskBJ8zIDzgrBbStme1jMrtrq9ayDlYQb?=
 =?us-ascii?Q?w/WoOnc8utXrW24RfcOew2tSFs2vG4H3R3VuDXnKdfGVbwAjpnAW3cW96LG3?=
 =?us-ascii?Q?v43U24dsBoHVqvoRYjR6ISQ1QssMTtqM+xKUq43Ced/25nH0ifHknJ65B/+T?=
 =?us-ascii?Q?+mkeKLjDNeDr8Dd4/Jcde1op60cTSCUPxigjqo6IU3d0Y3T/7RPU9Z11WKGy?=
 =?us-ascii?Q?gqsF+v0Tu+nmXZqXhm12OjR+J2CxklY2NBxb0m7A1LptMztOBlCZTUTJo85C?=
 =?us-ascii?Q?yRJ1h1tXNSWPr/uTk1dL+ZUtsAwdMQ3Gn4ZJJyPswHfy7qaIQVIULr1AN3d/?=
 =?us-ascii?Q?qvbaBdIqI2vQzZdYcvjTY19/Xz79AW4RZnHJN/QWCEq+qXmUMpARAAJZxk+u?=
 =?us-ascii?Q?4+x40XIiyHW727AOdky9m8Aia5xub3ji0JiwLy5MSp5bdbMfJYUdd8NivYFw?=
 =?us-ascii?Q?Iu4xn/JnwZiDrJawYgUB1+cNoBPEzteCTmXKe2W+2lVeg9unfNzLp1rw9zEC?=
 =?us-ascii?Q?9wlBDqpCqHCxyDBkS87UtgKhgDcMEeQCPl0OXXqxqjhz0PUcHyv3UrY2r0oQ?=
 =?us-ascii?Q?p10Ft4JV1Bn9R+gukUZtEe5NIehHLrHzU+LuFiCUKMCFv2XdJ2arzUrtV9nv?=
 =?us-ascii?Q?o3+vuFmo9NWUNtsbr/5yI1d27P6SgkVRbgJBANWxnROmuXPAmlX2trbPvFpp?=
 =?us-ascii?Q?LmiXgPANrLdyXfSu7GnFb844cJ3TF9eM/wupHB033ehPdaoEdDAypjm6loSg?=
 =?us-ascii?Q?rmcJLBsNvkzFwQ9Y7qAyd7efO713Xe/c1/7M7SIer5FCGB2HlrSqd2UwD9Og?=
 =?us-ascii?Q?r+KUUI4knFDwkbHn+EzZaJU2NiQVFj8q4tfL/mZRqViMeq/jg0yCONmd7odQ?=
 =?us-ascii?Q?fzGtkAs2jH1BPNc9gYa3aecNhYL517VGanLUvxkl1b2UsNF9bjAdXsOMrzC0?=
 =?us-ascii?Q?9ta8DuuBKbnwa5PR5S3ZeGVBzQ5xU1l6n4MKPHUKXyMlc5Fz61c8lLRfk5rJ?=
 =?us-ascii?Q?vMDiU6kpT3EcoqJ/Da3+Lfx0yVEFZjuAnv6ewCgQ1wgk28WScQw2VId7pDj0?=
 =?us-ascii?Q?RDO9yV9cc9/6vBhednAwLBwXCvwGUQ6QWGWR9z8FqAysZuDpMh6JB+6KxpIT?=
 =?us-ascii?Q?DIf0bJE9Q3WfKWAB0XC44sr5lh8CwTEEzhWdmzWWUc/KA7WzPfjh?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3486e6e-9665-4496-2de5-08df5cb39b22
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:18.3312
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l2lVEMdfyaKbG9nZOyB7rNrybVVCg4hvFZ08G0/xuUzt1fVDXvr3QF5RA9Gc9UbpLf3UGeW5iOw7GyBnKY0wgfRpEv8GWvQUVt89XSEjPCL+0oog5kqHwvHLANd6mlfK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7151
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement ETT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
ett_cfge_data is the hardware CFGE structure, so callers must know the
wire format and open-code endianness conversions. This interface is
hard to extend: once a new version changes the buffer layout or size,
updating the callers becomes cumbersome.

Add a version-agnostic struct ett_entry_data that uses native CPU types
and also carries the entry ID, and move the wire structure into
ntmp_private.h to keep it internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size and a pack() callback, and
select it via ntmp_get_ett_ops(), following the MAFT, IPFT, FDBT and VFT
tables.

Reshape the ETT interface around the logical config. ntmp_ett_add_entry()
and ntmp_ett_update_entry() now take a struct ett_entry_data pointer
instead of an entry ID and a separate cfge pointer.

A future version can then be added within the NTMP layer by providing
its wire structure, pack helper and ops instance. Callers may still need
small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              | 23 +++---
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 80 ++++++++++++++-----
 .../ethernet/freescale/enetc/ntmp_private.h   |  9 +++
 include/linux/fsl/ntmp.h                      | 23 +++---
 4 files changed, 92 insertions(+), 43 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 1931f1284754e..b0b9fa8ddbc5f 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -1251,16 +1251,17 @@ static void netc_switch_get_ip_revision(struct netc_switch *priv)
 	priv->revision = FIELD_GET(IPBRR0_IP_REV, val);
 }
 
-static void netc_init_ett_cfge(struct ett_cfge_data *cfge,
-			       bool untagged, u32 ect_eid)
+static void netc_init_ett_entry(struct ett_entry_data *entry, bool untagged,
+				u32 ett_eid, u32 ect_eid)
 {
 	u32 vuda_sqta = FMTEID_VUDA_SQTA;
 	u16 efm_cfg = 0;
 
+	entry->entry_id = ett_eid;
 	if (ect_eid != NTMP_NULL_ENTRY_ID) {
 		/* Increase egress frame counter */
 		efm_cfg |= FIELD_PREP(ETT_ECA, ETT_ECA_INC);
-		cfge->ec_eid = cpu_to_le32(ect_eid);
+		entry->ec_eid = ect_eid;
 	}
 
 	/* If egress rule is VLAN untagged */
@@ -1272,30 +1273,30 @@ static void netc_init_ett_cfge(struct ett_cfge_data *cfge,
 				      ETT_FRM_LEN_DEL_VLAN);
 	}
 
-	cfge->efm_eid = cpu_to_le32(vuda_sqta);
-	cfge->efm_cfg = cpu_to_le16(efm_cfg);
+	entry->efm_eid = vuda_sqta;
+	entry->efm_cfg = efm_cfg;
 }
 
 static int netc_add_ett_entry(struct netc_switch *priv, bool untagged,
 			      u32 ett_eid, u32 ect_eid)
 {
 	struct ntmp_user *ntmp = &priv->ntmp;
-	struct ett_cfge_data cfge = {};
+	struct ett_entry_data entry = {};
 
-	netc_init_ett_cfge(&cfge, untagged, ect_eid);
+	netc_init_ett_entry(&entry, untagged, ett_eid, ect_eid);
 
-	return ntmp_ett_add_entry(ntmp, ett_eid, &cfge);
+	return ntmp_ett_add_entry(ntmp, &entry);
 }
 
 static int netc_update_ett_entry(struct netc_switch *priv, bool untagged,
 				 u32 ett_eid, u32 ect_eid)
 {
 	struct ntmp_user *ntmp = &priv->ntmp;
-	struct ett_cfge_data cfge = {};
+	struct ett_entry_data entry = {};
 
-	netc_init_ett_cfge(&cfge, untagged, ect_eid);
+	netc_init_ett_entry(&entry, untagged, ett_eid, ect_eid);
 
-	return ntmp_ett_update_entry(ntmp, ett_eid, &cfge);
+	return ntmp_ett_update_entry(ntmp, &entry);
 }
 
 static int netc_add_ett_group_entries(struct netc_switch *priv,
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 69998b744035a..5ecd47f54511d 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -580,6 +580,34 @@ static const struct ntmp_tbl_ops *ntmp_get_vft_ops(u8 version)
 	}
 }
 
+static void ntmp_ett_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct ett_entry_data *_entry = entry;
+	struct ett_req_ua *req = buf;
+	struct ett_cfge_data *cfge = &req->cfge;
+
+	cfge->efm_cfg = cpu_to_le16(_entry->efm_cfg);
+	cfge->efm_data_len = cpu_to_le16(_entry->efm_data_len);
+	cfge->efm_eid = cpu_to_le32(_entry->efm_eid);
+	cfge->ec_eid = cpu_to_le32(_entry->ec_eid);
+	cfge->esqa_tgt_eid = cpu_to_le32(_entry->esqa_tgt_eid);
+}
+
+static const struct ntmp_tbl_ops ett_ops_v0 = {
+	.req_ua_len = sizeof(struct ett_req_ua),
+	.pack = ntmp_ett_pack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_ett_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &ett_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1403,33 +1431,39 @@ EXPORT_SYMBOL_GPL(ntmp_vft_delete_entry);
  * ntmp_ett_set_entry - add a new entry to the egress treatment table or
  * update the configuration element data of the specified entry
  * @user: target ntmp_user struct
- * @entry_id: entry ID
  * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
-			      int cmd, const struct ett_cfge_data *cfge)
+static int ntmp_ett_set_entry(struct ntmp_user *user, int cmd,
+			      const struct ett_entry_data *entry)
 {
+	u8 version = user->tbl_ver[NTMP_ETT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
-	struct ett_req_ua *req;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	int err;
 
 	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
 		return -EINVAL;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	ops = ntmp_get_ett_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = ops->req_ua_len;
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_ETT_ID], 0,
-			  NTMP_GEN_UA_CFGEU, entry_id);
-	req->cfge = *cfge;
+	ntmp_fill_crd_eid(buf, version, 0, NTMP_GEN_UA_CFGEU,
+			  entry->entry_id);
+	ops->pack(entry, buf, 0);
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
@@ -1445,20 +1479,21 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
 /**
  * ntmp_ett_add_entry - add a new entry to the egress treatment table
  * @user: target ntmp_user struct
- * @entry_id: entry ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id is the entry ID and the
+ * configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
-		       const struct ett_cfge_data *cfge)
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_ett_set_entry(user, entry_id, NTMP_CMD_ADD, cfge);
+	err = ntmp_ett_set_entry(user, NTMP_CMD_ADD, entry);
 	if (err)
 		dev_err(user->dev, "Failed to add %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	return err;
 }
@@ -1468,21 +1503,22 @@ EXPORT_SYMBOL_GPL(ntmp_ett_add_entry);
  * ntmp_ett_update_entry - update the configuration element data of the
  * specified entry
  * @user: target ntmp_user struct
- * @entry_id: entry ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->entry_id selects the entry and the
+ * configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_ett_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct ett_cfge_data *cfge)
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_ett_set_entry(user, entry_id, NTMP_CMD_UPDATE, cfge);
+	err = ntmp_ett_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry 0x%x, err: %pe\n",
-			ntmp_table_name(NTMP_ETT_ID), entry_id, ERR_PTR(err));
+			ntmp_table_name(NTMP_ETT_ID), entry->entry_id,
+			ERR_PTR(err));
 
 	return err;
 }
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index d75cde81f81cf..710ab88560c7d 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -333,6 +333,15 @@ struct vft_resp_query {
 	struct vft_cfge_data cfge;
 };
 
+/* Egress Treatment Table Configuration Element Data */
+struct ett_cfge_data {
+	__le16 efm_cfg;
+	__le16 efm_data_len;
+	__le32 efm_eid;
+	__le32 ec_eid;
+	__le32 esqa_tgt_eid;
+};
+
 /* Egress Treatment Table Request Data Buffer Format of Update and Add
  * actions
  */
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 2f00c3b3d7a78..e756b6f8d9e16 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -224,8 +224,11 @@ struct vft_entry_data {
 	u32 et_eid;
 };
 
-struct ett_cfge_data {
-	__le16 efm_cfg;
+struct ett_entry_data {
+	u32 entry_id;
+
+	/* CFGE_DATA */
+	u16 efm_cfg;
 #define ETT_EFM_MODE		GENMASK(1, 0)
 #define ETT_ESQA		GENMASK(5, 4)
 #define ETT_ECA			GENMASK(8, 6)
@@ -234,11 +237,11 @@ struct ett_cfge_data {
 #define ETT_FRM_LEN_DEL_VLAN	0x7c
 #define ETT_FRM_LEN_DEL_RTAG	0x7a
 #define ETT_FRM_LEN_DEL_VLAN_RTAG	0x76
-	__le16 efm_data_len;
+	u16 efm_data_len;
 #define ETT_EFM_DATA_LEN	GENMASK(10, 0)
-	__le32 efm_eid;
-	__le32 ec_eid;
-	__le32 esqa_tgt_eid;
+	u32 efm_eid;
+	u32 ec_eid;
+	u32 esqa_tgt_eid;
 };
 
 struct bpt_bpse_data {
@@ -312,10 +315,10 @@ int ntmp_vft_add_entry(struct ntmp_user *user,
 int ntmp_vft_update_entry(struct ntmp_user *user,
 			  struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
-int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
-		       const struct ett_cfge_data *cfge);
-int ntmp_ett_update_entry(struct ntmp_user *user, u32 entry_id,
-			  const struct ett_cfge_data *cfge);
+int ntmp_ett_add_entry(struct ntmp_user *user,
+		       const struct ett_entry_data *entry);
+int ntmp_ett_update_entry(struct ntmp_user *user,
+			  const struct ett_entry_data *entry);
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id);
 int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
-- 
2.34.1


