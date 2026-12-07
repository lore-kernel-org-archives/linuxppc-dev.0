Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0F8606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 07:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HUal22pz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjZ0z3CDJz30WQ;
	Mon, 07 Dec 2026 18:46:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20f::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796629587;
	cv=pass; b=Vi9n1ZuyJRBvTUQD/UxmB5Tyq963sZ/l1BUTy9Zt6q/lewqe2byzSpIqH4XYdFwodSnsUyM9Sc4oaqiuYEOTw1OgmED0wGzjEgm2aF920Rlpjqqsc87uUo5MxznE107bga4w5SRFBDhmSCB5sIv8QGVaefw24yoy2Tot6qWqydzBfDtIm9yngLw1z4nD2frVQbOcr+OjltSiqbrzx+6OiYEceTU8HcROKe4NNx+zeuq6zNQerEIjp8c5A/6yMJ3kd7YgB/UWUr7BanaAUy48wO/Fjurt3RHvkKy4Rov5vtEnHLIGx5ScKaYgVFw/GSFVDcnTmgRP7pHOEvQ0Yxt1Lw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796629587; c=relaxed/relaxed;
	bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=ewgdZNzA3S/2u49FFXS47v2eBj5uC8rZrsKb3LnnCXqMVYrjOf+B71NddaF32NMdYP2TMEacnrSqS9QAX4ijOUhWwHRFCF/rqqKcmgIvwJ72yHaVaOpeMvI84OYrEgTFSN+KOiPPkVT4Kye7uzVTQl1XS3+zGoKVoNLR5eNuL//3fAsofewk3q+lQXid+RckpuDsHTCkFQSw60zZxmykoaKymuYg8U/Bvz/G06y5pJNXQCGZF4G6K5mOY4oAwtZzVMVRxheiw9CEduZ28FJYT8FpUXsHoaZZyEDzhMH3SUqAvPPcf+8Zinu961+bPPxpZILOV75lB21VMXXjtGgfNg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HUal22pz; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HUal22pz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20f::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjZ0x32kZz2yDm
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 18:46:25 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NF5NmUtCWMbGEe9ALpSEI7la+XmGy0YEIe5YKL+7oCc1p+wu2XhE2pzRZdhbKGqJdd90kX/24mvthNma02zfWvdwoP3L/JsShG3XnRgCQlS2t17EXbBaiiMrL9hdhav8/7IsD6MT9w/EV6hy0U2Qp8R8QAvDp2ndNFUHZGlESwMV9ipkqn8UX41/Ke5tQZ7xVV4OjRJWOX/m+qtocbEM3BwDva5obNkEfMr1X3Vwp8wG4CARoVunOl2gufbHqh2aYFezbIX7/PTav1V+z6i8z8vPMEZE+RwuAbmG+F9JEr+j5x06KR2uBfK/dPXVm00S82KDlLBR7j71pRKFr5S6+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
 b=fxX3yordROQ9YxA5ctchTR4u29pyzrySpaVZRjxFNVKuJVMfuywrO4qIIoebVMrdAQ7EDk8F76hhoaBPqVklKq9mtb+ifTMtg1Q5TZ1QnDAC8yNThe2ct9JqApjYHTltMz/21YN1xrSKCejz5SS+fBUGC1fKrZRsusN0+VYqt0NuMazSF116otVzeImTrjZpzfb2tQ9W3KSLledQg15k0e6Dc7m9kQM+H6hj0HuwfcZwFVtq4UxUT91qs8Wfa/hb7nJSOImHKoUpNpoff+Q+pXLLQLAsTFg/HWlRdVBdS+qmRWhjZ0XWXXjL3GUFcj7KqExUCcR2fKzQX/oKdo8Rbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QjlkaIh0m0NobbqsRtKx4glZG5ahs8ogNob2HB6D91o=;
 b=HUal22pzo87gBA/u32E5VH42kzBQA09Lq8oWplFEh5Y1DMN75C4xeRA8D7B/CeGuuZQ3hSTF0/UK9WtcUlSHk3A+rnWMB5dsYgUkhIVtf6gyBkrca7j2FNG6CPWpK92VkaXWatMetBJ04W3rRY/yz4UOrNqj1vrkEYAF9H7W4wmYqNJz0RWkZfZrQeXkchQWhZ+tE+k+EqTV2bX7G6U86Iy3BPwjlfEganVq96dhHKoRFoTt32FFX8qwdDQdOA4HJaHD63XAARySM7UMn+xx+Pe7M/xd4B/3aglJFf+BGz5NUnlD3+EO/mvkcvPJ61VwPqp8PfXyWlJUB4ycTRo3Lg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AS8PR04MB8578.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 07:46:09 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:46:09 +0000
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
Subject: [PATCH v2 net-next 01/14] net: enetc: use an ID-indexed array to track NTMP table versions
Date: Mon,  7 Dec 2026 15:50:54 +0800
Message-Id: <20261207075107.1711731-2-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
References: <20261207075107.1711731-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR01CA0053.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::7) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AS8PR04MB8578:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7a284548-83ac-4f78-9e5f-24aa2c5ca215
request-id: f021270b-7004-49f8-beb5-08df5436282c
X-MS-Office365-Filtering-Correlation-Id: f021270b-7004-49f8-beb5-08df5436282c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|7416014|376014|366016|23010399003|921020|10067099003|261102130727099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	yYsSKNrYqbDPGLYqbzJw6wnZUdL/mwGTF9jP/48hPn/yaxdwKmkbtBATc5AlNTZrXxKdHhxhuQJbyO4PI3LnxQaTItMPF+U9/PyrZagDGJMvfCSS5+4Bg5LfBdXRbvSkRlUfnNl+gUzkD6RUWx/Rwm7YVQfOL80h44rARYaJ70YZPq40A57mtHlJTX6qeCopBAmeobHPr7eSqPacvO8G0HuzlhkTrk4f0IZ/Qbc7pkcTzv5/04MowyKBYHue4zOqKlaVoyO9CuPdtknw0a85rESwVFb8tFcehYNmqYrqZH6CF3eAFLm98RdFpRUw1PsI8Wpx/dO0PjuZ44nMw0RIKc97ApII4b9mHBHNBs46bBIDbKOZTTEuQ34MMKIEFz3EXvd14nnz2mDwhggznLOC8PBW+GNPTIO8/emzSWl01nGvKCnlz5Eh4+AJV40RMLmltGYhsOhGMhGKEc4Otc+fuuyJVrMnqUV23OBgoqASEjLG1vGisxzHA6pa0Pz1PkHEK4Q1ssWhITnirBlQinNzrXIOP5ACbvTSnTkgVtWwvlID/3gQw2A/ATCOBbSqNKanzfMkO2EB1fRf/EDxsJOXl5Tzp052W8X0FpSRYL9SC3Wr+/AQNujuEGmE++EDUuEKQVYsMTGa7I4Gc/IXIoKX2TSbIdXTtTP+JOQetsGVd9ew82svGlurybpA1nUr0/BBvG/+r/60eaM+nbjzLAP70w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(376014)(366016)(23010399003)(921020)(10067099003)(261102130727099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TraAocfhjt3F/TXAc/IhqmnYFdXwn2ZYOGrhF9NvEmsdArjvJn/0lOtxv0kV?=
 =?us-ascii?Q?PLsk4IXhf9gz5t4SFnohRUSpCdovlyh4OoY9rQEoLgxL/vMg7hVkO53TRohY?=
 =?us-ascii?Q?s+pq49+vhg/dXv8jlpjCnsteegnuy/aHDzcKSK4eH6ln0a3UmgYTOC5Bgcp2?=
 =?us-ascii?Q?/963xHoGbu2jCwbW+a2l25gHN3PwhvjqEpoDreEo20HHKtDJATPCYskn9Jc9?=
 =?us-ascii?Q?pqOoPprpihu1jyeWxaemEDED35tAohd/tmVCcVCduEzNO42+Z31esp8CQFWN?=
 =?us-ascii?Q?JCPwPdoUFNl5uwSuC5p/eLBFkN6YUbhDowQqlM3ftep+FQHDJAUq9396uqX6?=
 =?us-ascii?Q?RBHPymooppkw8PHj1PTYjC6MyIexVos7NsqXELSKIaHfFKXEu0/hJATU6Csz?=
 =?us-ascii?Q?V4YzgQGZIhAMLD6T7NjUHIltPdMoY1L1tZLDl4IkpfkW8ebnVNbLqthPARlQ?=
 =?us-ascii?Q?WqrGZMmHEVIX1KD0Afc5DfZqK+4JjKKt01ziM1rIJ5fz4OBPyTrRfNs15IC7?=
 =?us-ascii?Q?X+dMJHYpSkmekYiGmZ8Uu9YhBEFxcq4DrtAULuBMtQxFiRKTZAX+sMAl9CMz?=
 =?us-ascii?Q?3Hft4Pao2v88nzkAgnvzjgrsH7SDyxH2c49Z6KJxHE1SuGH+nv5Qd+XOI2Gt?=
 =?us-ascii?Q?LT6Pae/L0tyP86Y5sL5Co2k0DYqYy6VW71ntoyYFFRt1kgh4Wdxx44mrReK9?=
 =?us-ascii?Q?2xyOafB+xdjflxkAgwYMcAsrP83xC94zhn0IITFFP0t0vNMOFbZvbGffNKnp?=
 =?us-ascii?Q?WFtHNL8JHrz73XptdjyaUx0zyX7dWPxsQX7SRRX5Y/YOBaaT9NJr7kJSq5hc?=
 =?us-ascii?Q?pjIAKYFAXF91xXKZFG81Gk8go7WSFTVrVfIngTKpxrzAzwRrqp2Dm4PjDgV4?=
 =?us-ascii?Q?XZgEiRxRxtaVorOiGI1mn0sa+FpLr+vqUz7q+thwlW3B6Ny0aAmzlZgQKTSR?=
 =?us-ascii?Q?tS6txc8WuYkKhWqjTDlIZyksNm9PrBq+p5Xm3w2IAee0PujqV1vRmXONaweB?=
 =?us-ascii?Q?pcocO8TZUAD8/MQ4qT3FklA8Lgj4Af/dW7ntYdHfLyYnGiJPWjUJmTuY/ate?=
 =?us-ascii?Q?eXGXU3DrHrbuTyyhlcEzaoPPRNlC5v0YiOZGkxgXd9/20Tm/gsgYNW7cM5m+?=
 =?us-ascii?Q?9mok0t1TmqyT1HUMJR/9qWn76R+Ez2UXx6XHErC0H/6TCZOm0UCiK3osmaMe?=
 =?us-ascii?Q?vRnI33ikUVSBntUMNsju3udOUxNUktJboZEZz1CePpuBrGo8WsHZD7fAwcSD?=
 =?us-ascii?Q?Ijmblq+re4ALgn2P7FfQXHXeNGe/LdFM07Nrw9xr8NqsUGg5MVwSD0syhI8j?=
 =?us-ascii?Q?b4LbBue7VWvgq+Afh95PQIT6XVQYE2yTs42xuhIyiXyAGE6UEFmu8an8FMwl?=
 =?us-ascii?Q?F/o/uArnVLN6Kb+Fsc64WHk7tJtBWe2JfUOqrNfHvW2uXbdyXQi8ofhamu1P?=
 =?us-ascii?Q?VAhwYnvo+fDZBL6ZMDCf+MNuM5T8oLBBy9pwR4rWu6lnMRxougKfyOWy9iLy?=
 =?us-ascii?Q?Vo0OrUgZWNPp/+Pt9ejtntIs+8ieDLdGeOCoTkdYWPt9rPKPas9rC8mxZjQS?=
 =?us-ascii?Q?lkwcmZWJml9kKl+eHhudhZLk5sdqswmoQlkt2jJl981QNYbiwshTulntTV6o?=
 =?us-ascii?Q?BkigXOqQd6OTs94WfF2TX+rb7o8f6FiGvZc8qsN/SAxWELl8Dblryy2Nillw?=
 =?us-ascii?Q?ZNaoB8c7YkYyioXTwzmAsQkVKNHLGTO+fpP1kDVoqhwl8x4phTatAXAQ/ZWc?=
 =?us-ascii?Q?kv2mYBOZ/EyM4HxC7PtRbYlYgJb4uBbTPSUVWYFZS2dRLaQ98KzC?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f021270b-7004-49f8-beb5-08df5436282c
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:46:09.0625
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bQX4UahO5RcznCL3Ul6vX2v6MGAfuzevSRMAcq1PgkyPVXOMOVTyNzCEH5vmbFkRiLZ2IdH+RnOvYjs8CQjh0uhhhHEpbbBq73cQDhOM+DKzs7lY9htxUY+a1iKqS+rr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8578
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

The NTMP table versions are kept in struct netc_tbl_vers, one named
u8 field per table, while the table IDs are duplicated as private
macros in ntmp.c. Callers must pick the right field by hand, and the
version has to be passed around even though the table ID is known.

Move the table IDs into a public enum ntmp_tbl_id with an
NTMP_TBL_MAX_ID sentinel, and replace the per-table fields with a
single u8 tbl_ver[NTMP_TBL_MAX_ID] indexed by table ID. Update the
call sites accordingly and drop the redundant tbl_ver argument from
ntmp_delete_entry_by_id().

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  2 +-
 .../net/ethernet/freescale/enetc/enetc4_pf.c  |  2 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 67 ++++++++-----------
 include/linux/fsl/ntmp.h                      | 23 ++++---
 4 files changed, 43 insertions(+), 51 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 6c19b3a811aa9..b071c0c1e46a5 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -397,7 +397,7 @@ static void netc_init_ntmp_tbl_versions(struct netc_switch *priv)
 	struct ntmp_user *ntmp = &priv->ntmp;
 
 	/* All tables default to version 0 */
-	memset(&ntmp->tbl, 0, sizeof(ntmp->tbl));
+	memset(ntmp->tbl_ver, 0, sizeof(ntmp->tbl_ver));
 }
 
 static int netc_init_all_cbdrs(struct netc_switch *priv)
diff --git a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
index b7e7201e6a71a..3074b8aac556f 100644
--- a/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
+++ b/drivers/net/ethernet/freescale/enetc/enetc4_pf.c
@@ -470,7 +470,7 @@ static int enetc4_init_ntmp_user(struct enetc_si *si)
 	int err;
 
 	/* For ENETC 4.1, all table versions are 0 */
-	memset(&user->tbl, 0, sizeof(user->tbl));
+	memset(user->tbl_ver, 0, sizeof(user->tbl_ver));
 
 	err = enetc4_setup_cbdr(si);
 	if (err)
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 0d83f0c9dc6ee..1fb7aa7a6e62e 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -18,16 +18,6 @@
 #define NTMP_BASE_ADDR_ALIGN		128
 #define NTMP_DATA_ADDR_ALIGN		32
 
-/* Define NTMP Table ID */
-#define NTMP_MAFT_ID			1
-#define NTMP_RSST_ID			3
-#define NTMP_IPFT_ID			13
-#define NTMP_FDBT_ID			15
-#define NTMP_VFT_ID			18
-#define NTMP_ETT_ID			33
-#define NTMP_ECT_ID			39
-#define NTMP_BPT_ID			41
-
 /* Generic Update Actions for most tables */
 #define NTMP_GEN_UA_CFGEU		BIT(0)
 #define NTMP_GEN_UA_STSEU		BIT(1)
@@ -323,8 +313,7 @@ static const char *ntmp_table_name(int tbl_id)
 }
 
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
-				   u8 tbl_ver, u32 entry_id, u32 req_len,
-				   u32 resp_len)
+				   u32 entry_id, u32 req_len, u32 resp_len)
 {
 	struct netc_swcbd swcbd = {
 		.size = max(req_len, resp_len),
@@ -338,7 +327,7 @@ static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 	if (err)
 		return err;
 
-	ntmp_fill_crd_eid(req, tbl_ver, 0, 0, entry_id);
+	ntmp_fill_crd_eid(req, user->tbl_ver[tbl_id], 0, 0, entry_id);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(req_len, resp_len),
 			      tbl_id, NTMP_CMD_DELETE, NTMP_AM_ENTRY_ID);
 
@@ -413,7 +402,8 @@ int ntmp_maft_add_entry(struct ntmp_user *user, u32 entry_id,
 		return err;
 
 	/* Set mac address filter table request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.maft_ver, 0, 0, entry_id);
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_MAFT_ID], 0, 0,
+			  entry_id);
 	req->keye = maft->keye;
 	req->cfge = maft->cfge;
 
@@ -446,7 +436,7 @@ int ntmp_maft_query_entry(struct ntmp_user *user, u32 entry_id,
 	if (err)
 		return err;
 
-	ntmp_fill_crd_eid(req, user->tbl.maft_ver, 0, 0, entry_id);
+	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_MAFT_ID], 0, 0, entry_id);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, req, &swcbd, true);
@@ -466,8 +456,8 @@ EXPORT_SYMBOL_GPL(ntmp_maft_query_entry);
 
 int ntmp_maft_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
-	return ntmp_delete_entry_by_id(user, NTMP_MAFT_ID, user->tbl.maft_ver,
-				       entry_id, NTMP_EID_REQ_LEN, 0);
+	return ntmp_delete_entry_by_id(user, NTMP_MAFT_ID, entry_id,
+				       NTMP_EID_REQ_LEN, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_delete_entry);
 
@@ -490,7 +480,7 @@ int ntmp_rsst_update_entry(struct ntmp_user *user, const u32 *table,
 		return err;
 
 	/* Set the request data buffer */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.rsst_ver, 0,
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_RSST_ID], 0,
 			  NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU, 0);
 	for (i = 0; i < count; i++)
 		req->groups[i] = (u8)(table[i]);
@@ -529,7 +519,7 @@ int ntmp_rsst_query_entry(struct ntmp_user *user, u32 *table, int count)
 		return err;
 
 	/* Set the request data buffer */
-	ntmp_fill_crd_eid(req, user->tbl.rsst_ver, 0, 0, 0);
+	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_RSST_ID], 0, 0, 0);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(sizeof(*req), swcbd.size),
 			      NTMP_RSST_ID, NTMP_CMD_QUERY, NTMP_AM_ENTRY_ID);
 
@@ -584,7 +574,7 @@ int ntmp_ipft_add_entry(struct ntmp_user *user,
 	 * the entry. The STSE_DATA is not present in the request data for
 	 * 'Add' operation.
 	 */
-	ntmp_fill_crd(&req->crd, user->tbl.ipft_ver, NTMP_QA_ENTRY_ID,
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_IPFT_ID], NTMP_QA_ENTRY_ID,
 		      NTMP_GEN_UA_CFGEU | NTMP_GEN_UA_STSEU);
 	req->ak.keye = entry->keye;
 	req->cfge = entry->cfge;
@@ -623,9 +613,7 @@ int ntmp_ipft_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
 	u32 req_len = sizeof(struct ipft_req_qd);
 
-	return ntmp_delete_entry_by_id(user, NTMP_IPFT_ID,
-				       user->tbl.ipft_ver,
-				       entry_id, req_len,
+	return ntmp_delete_entry_by_id(user, NTMP_IPFT_ID, entry_id, req_len,
 				       NTMP_STATUS_RESP_LEN);
 }
 EXPORT_SYMBOL_GPL(ntmp_ipft_delete_entry);
@@ -657,7 +645,7 @@ int ntmp_fdbt_add_entry(struct ntmp_user *user, u32 *entry_id,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, NTMP_QA_ENTRY_ID,
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], NTMP_QA_ENTRY_ID,
 		      NTMP_GEN_UA_CFGEU);
 	req->ak.exact.keye = *keye;
 	req->cfge = *cfge;
@@ -715,7 +703,7 @@ int ntmp_fdbt_update_entry(struct ntmp_user *user, u32 entry_id,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, NTMP_GEN_UA_CFGEU);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, NTMP_GEN_UA_CFGEU);
 	req->ak.eid.entry_id = cpu_to_le32(entry_id);
 	req->cfge = *cfge;
 
@@ -747,9 +735,7 @@ int ntmp_fdbt_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
 	u32 req_len = sizeof(struct fdbt_req_qd);
 
-	return ntmp_delete_entry_by_id(user, NTMP_FDBT_ID,
-				       user->tbl.fdbt_ver,
-				       entry_id, req_len,
+	return ntmp_delete_entry_by_id(user, NTMP_FDBT_ID, entry_id, req_len,
 				       NTMP_STATUS_RESP_LEN);
 }
 EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_entry);
@@ -785,7 +771,7 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
 	req->ak.search.resume_eid = cpu_to_le32(*resume_entry_id);
 	req->ak.search.cfge.port_bitmap = cpu_to_le32(BIT(port));
 	/* Match CFGE_DATA[PORT_BITMAP] field */
@@ -857,7 +843,8 @@ int ntmp_fdbt_update_activity_element(struct ntmp_user *user)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, FDBT_UA_ACTEU);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID],
+		      0, FDBT_UA_ACTEU);
 	req->ak.search.resume_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
 	req->ak.search.cfge.cfg = cpu_to_le32(FDBT_DYNAMIC);
 	req->ak.search.cfge_mc = FDBT_CFGE_MC_DYNAMIC;
@@ -910,7 +897,7 @@ int ntmp_fdbt_delete_ageing_entries(struct ntmp_user *user, u8 act_cnt)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
 	req->ak.search.resume_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
 	req->ak.search.cfge.cfg = cpu_to_le32(FDBT_DYNAMIC);
 	req->ak.search.acte = act_cnt;
@@ -961,7 +948,7 @@ int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.fdbt_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_FDBT_ID], 0, 0);
 	req->ak.search.resume_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
 	req->ak.search.cfge.port_bitmap = cpu_to_le32(BIT(port));
 	req->ak.search.cfge.cfg = cpu_to_le32(FDBT_DYNAMIC);
@@ -1015,7 +1002,8 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.vft_ver, 0, NTMP_GEN_UA_CFGEU);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID],
+		      0, NTMP_GEN_UA_CFGEU);
 	req->ak.exact.vid = cpu_to_le16(vid);
 	req->cfge = *cfge;
 
@@ -1101,7 +1089,7 @@ int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl.vft_ver, 0, 0);
+	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID], 0, 0);
 	req->ak.exact.vid = cpu_to_le16(vid);
 
 	/* Request header */
@@ -1150,7 +1138,7 @@ static int ntmp_ett_set_entry(struct ntmp_user *user, u32 entry_id,
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.ett_ver, 0,
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_ETT_ID], 0,
 			  NTMP_GEN_UA_CFGEU, entry_id);
 	req->cfge = *cfge;
 
@@ -1220,8 +1208,8 @@ EXPORT_SYMBOL_GPL(ntmp_ett_update_entry);
  */
 int ntmp_ett_delete_entry(struct ntmp_user *user, u32 entry_id)
 {
-	return ntmp_delete_entry_by_id(user, NTMP_ETT_ID, user->tbl.ett_ver,
-				       entry_id, NTMP_EID_REQ_LEN, 0);
+	return ntmp_delete_entry_by_id(user, NTMP_ETT_ID, entry_id,
+				       NTMP_EID_REQ_LEN, 0);
 }
 EXPORT_SYMBOL_GPL(ntmp_ett_delete_entry);
 
@@ -1247,7 +1235,8 @@ int ntmp_ect_update_entry(struct ntmp_user *user, u32 entry_id)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd_eid(req, user->tbl.ect_ver, 0, ECT_UA_STSEU, entry_id);
+	ntmp_fill_crd_eid(req, user->tbl_ver[NTMP_ECT_ID], 0,
+			  ECT_UA_STSEU, entry_id);
 
 	/* Request header */
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
@@ -1284,7 +1273,7 @@ int ntmp_bpt_update_entry(struct ntmp_user *user, u32 entry_id,
 	 * which is maintained by the hardware. The BPSE_DATA is not present in
 	 * the request data for 'Update' operation.
 	 */
-	ntmp_fill_crd_eid(&req->rbe, user->tbl.bpt_ver, 0,
+	ntmp_fill_crd_eid(&req->rbe, user->tbl_ver[NTMP_BPT_ID], 0,
 			  NTMP_GEN_UA_CFGEU | BPT_UA_BPSEU, entry_id);
 	req->cfge = *cfge;
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, NTMP_LEN(swcbd.size, 0),
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 764ef28926085..d21218ad33395 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -30,15 +30,18 @@ struct netc_cbdr_regs {
 	void __iomem *lenr;
 };
 
-struct netc_tbl_vers {
-	u8 maft_ver;
-	u8 rsst_ver;
-	u8 fdbt_ver;
-	u8 vft_ver;
-	u8 bpt_ver;
-	u8 ipft_ver;
-	u8 ett_ver;
-	u8 ect_ver;
+enum ntmp_tbl_id {
+	NTMP_MAFT_ID		= 1,
+	NTMP_RSST_ID		= 3,
+	NTMP_IPFT_ID		= 13,
+	NTMP_FDBT_ID		= 15,
+	NTMP_VFT_ID		= 18,
+	NTMP_ETT_ID		= 33,
+	NTMP_ECT_ID		= 39,
+	NTMP_BPT_ID		= 41,
+
+	/* Add new table ID above here */
+	NTMP_TBL_MAX_ID,
 };
 
 struct netc_swcbd {
@@ -70,7 +73,7 @@ struct ntmp_user {
 	int cbdr_num;	/* number of control BD ring */
 	struct device *dev;
 	struct netc_cbdr *ring;
-	struct netc_tbl_vers tbl;
+	u8 tbl_ver[NTMP_TBL_MAX_ID];
 
 	/* NTMP table bitmaps for resource management */
 	u32 ett_bitmap_size;
-- 
2.34.1


