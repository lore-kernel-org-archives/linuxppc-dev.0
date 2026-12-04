Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB718606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EYmBhcP5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgjKq6sM0z30g6;
	Fri, 04 Dec 2026 18:09:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796368175;
	cv=pass; b=bdVs4bvJGb2F2RxpHuYS2VeV4BfGhHIhktOu2Gg0yPBpb/AkNY3O5GQA9S50anIjEArzVjKfP5p+Z9fcNm7vN97ZrTnqvNfO/FONlZd//FWqr0vTjhtnIrdYT9MDELNImAfhIanOJS025QxulMXKvWz/j5eXkuhj+8pBrDstDhKLcYRZ+bcEGMaYMKcwDrgm2JZ0oDxejV9VibzqK9EzbKwIh+aF+kQUZVYyJR0SN9AooTcyiIXsheaOGsD2HK0YMAn0W95fMi2wzln6b/KjY0H4j33QPoj0Rtsy5F9rtyaAHa42hoiqnDOkk7mYPJa01oCw1QtjFxzD9rPdC4TWKw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796368175; c=relaxed/relaxed;
	bh=eTLtFXHUb87zhElsazAOXPAkKQSRumOc7zoOVaASoH8=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=JIRXhTsSBBvcNgrFQ/tJaKGG8Ix7IJW8NyDEb5IooQjug3gF6jPY6eMsZ3j1f9prISRnoD3hytj0y84nfnuDWYL6Kgxap3773t2MKy/UiO3h24T1TkgLV9uoIDOKSfhK3mbsoOjNoXvyO76uy3tin0MivxnE+T2H5cHjCVDgCx8IpLw6T3V0+kcm7XhJb9EKk3zDg/y+GDF5AjlYbsoaCWgu6FE3pT0cHruMZd7+jn0ZCYBLl6dQfHy5NGvBWdjTzNImA5JE0Nin1lpNU/DS3//zGNVlkGpraoepnTn5efHXxZvGOmPuw9CMTnV8xYK75MBZ8g06udSBCe7nBh0czw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EYmBhcP5; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EYmBhcP5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgjKp30dFz3bWn
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:09:34 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jme5X3IBO9/7LXXf4lhvkul5SeuTTCZaJJXoPEZQJVRUr080XQxUXKo/Tq7qYcXklcbOMxxH6w0zxNIiWLzR7Np+Fq3OKydjp5lqGSv9rt9gnf/YbDORY4VjomY34mKMdg4QwPDrHeakQ+inHxLLgP9ylCcwh1XckvXPKEUR6NltuQ9JMvV99uOwoCc1mry8nZzCxmHEENcvbokF6UGLMMFPeWYKAJWLlrS2366tkylmPvzOyO8ZMRlHfUSsw6+zpCKMU1FbqGpyDA7WND+UzfE8NzPlDCFUMNZgv+MIE7eTOhrTo6XDKLhYmLjaLTTP+nIg+/jZ6XfkG4syuIg0Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eTLtFXHUb87zhElsazAOXPAkKQSRumOc7zoOVaASoH8=;
 b=GLR42iwEkGOua/KwGSBIDyGbUprNc3gyuCVtTzKesBCch+J00A5ijpYo618c7I/2NC4ZfGwQDKxHCBQVAvVQrk7dlgIWMdWBkeh905hV1iVrddDUSUR9gq3ZtVwqm+TZjqsvb1evkN1bctg3/ildd3MlWvJdKBKqknTQA4lg0in21GczMtsKyfK8U350SmMFsw/7s9qCmP0SNwQGDHqsrElrrJYKdXu0UcWPqGR/WKA1sgKk0mBtNp6io/fnX09WkVzQubaDiFuYdrfH81kjXuT1mHvC+gefy7eSqMQij/b5RxxhWawh1y+5rCmQI4EJVx2vOANAUi+XcHRK78wZzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eTLtFXHUb87zhElsazAOXPAkKQSRumOc7zoOVaASoH8=;
 b=EYmBhcP5Ph+61Wt4YLFGBd/o71d/FTd+DWgewAn9Snjlg9jH37HcpnE+oBUK4CmE/MNbXqZKAl7kcW9DQ0CL0vba6ZOcOdA5cMHB6XLNrqLuFk99Xay3+G8uOA0s+oURmdb3LOJiud47CJfWMOjNA/XOdptRFN5GV34rlpOljSN2e2rARqU+ZGJo+FabPyYiwJjxmSyjE75o+osnb1gCztgRtP6GrfToUtKM8EgqQQnAQ+m2hkMw5SZg9XQB9vQwQ/v4qnVIitFcH6qPjXjDJP3QRQE8nCFP+SgixqH9HV+bvbjCEDarVLH7GAMpKwbBzKWAxJdCr1B8C1MF3af8kw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by AMBPR04MB11763.eurprd04.prod.outlook.com (2603:10a6:20b:6f2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 07:09:32 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:09:32 +0000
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
	richardcochran@gmail.com
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net-next 05/14] net: enetc: decouple VFT logical config from hardware wire format
Date: Fri,  4 Dec 2026 15:14:01 +0800
Message-Id: <20261204071410.692071-6-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204071410.692071-1-wei.fang@oss.nxp.com>
References: <20261204071410.692071-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0060.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::17) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|AMBPR04MB11763:EE_
X-MS-Office365-Filtering-Correlation-Id: c2ad84eb-6fe0-4a3b-ff01-08df51d58bac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|22082099003|18002099003|921020|10067099003|56012099006|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261022113327099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261102130727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	StSHDso4HBg1cqN7c7szrS7+72A1+kTHb5gcVwWIcYZYOfgCz1xb3ywukX+FthHAabmr5+px6Vpswmu54TV1yWzCB/8G+FQkZbKro2V4UPtkTbJ1i08lR4DHfT0c6NCoioRvt5uXT6KbPJxeymejxUlpOIMAKvFbg44PvR2DaSaK4erkEUUheYkg7pUVZ6QNoTFYEvis5upe1gGGfesILCS9SYLrRbTk4Hi2c0Qzej696tMN4moiW5TMPQ3EKEEjrZIOC+Ck8+qRLmzIZt/Ba+4z/oNdufpfwtsTLHmWn5xaNroYajwjEgC8VIGORM7VyjmTtgNkOvx72rMHIXaiVpwHbk3OT5KV/IzHrA1TapvxsoP3YW9MXfe4zfhJHaBuEQUn7ZgCUE2Dtky71A2ujzw6p+JMeUq7+qd44159ddXUeYXBxHyxrLnZ1HaC2cJquJiBv+Q9g0RfC8h3xzEyGreixNO5Gszl/GSWPVQMvxTMHbzAvp2aC+Q3vmxSJcbf+tZWWP414ShDuSTvzsCfrC1/b05OaLa5iaYDl41gPsywdyNt36KgRk5yVqIMY7CgNQlsQu38am8Xj4hGgGrw+qZZ9OZmjeCZ1uN4ywCFVm3UNMHkTVQYBnOKp6AF3DFyPWLQ2YBjdpR2WD7kMpkII0xqvvtlTrCIunuZzyYb3eQJ5T5ZS/1YLsOE29T8i1q1n4l3DeiGU/EhEzE3IwFxgg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR04MB7216.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261022113327099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261102130727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NHeSArAkaYcKx2IAVNcL8yod+hhxzrJ1KEPmuM4zlIYfMaQvK47vV9MwIqLl?=
 =?us-ascii?Q?X39yocaMkoLvn7jXza/Sq7DEnNEuqmzLBCYZuBRGdk6MKYfJo0m2SQk5/wPI?=
 =?us-ascii?Q?RQAOTcbMhyi2pnlTZobCcpbyY3F5Dr0DpIgqUWVq6BbaAX9vau6H6wN9Leu2?=
 =?us-ascii?Q?GzR3nF+kemqyFBpLD3nIibrMeoBBBmT69idXqD9flr6teALvH4e07oU7dyGL?=
 =?us-ascii?Q?xK4oEKvUgDJYS9uRcu+kWWQJV7J/lgwxUzpR8s3MVXRZDKgS6Zs4CnLfZvTk?=
 =?us-ascii?Q?iSbQeTxl93AkNYtS940f1E5D0D8TlCa5Ate/0Ux9W/jxZ/Dbis9eAjwV417M?=
 =?us-ascii?Q?i/7/KCblC7+rRnLWqOyCQ0rOsjM37jZK7pnbA+vYPdcJf3o/wnRowbq0PZzh?=
 =?us-ascii?Q?w5x4owOC3eOfEptWZ+tEz1wnN4sOzVCddYSkKdA9uU8omWS4N+nRjG+nLF3x?=
 =?us-ascii?Q?ufN8llc0UvQ4QciClzyhw5lRhYnJN6s2QKy8OlAbrkInOKUScPrJAEZjSYH0?=
 =?us-ascii?Q?qnzgyNGyJs48N5Fl38aj2lz7ruADrG/QV46qI7tmJaD+cZshAxYY31iTdtFE?=
 =?us-ascii?Q?jlB+TLcbwSVxF2cEw3YkvtCgN3iNvTsl414sHJNt4b7RMYcl080cpd6ACyja?=
 =?us-ascii?Q?VvRJ6Myv29bn87KqeAejFiKKm4J9qg7WPFANWpvVKtouaJ/NoZgU1cmRb96N?=
 =?us-ascii?Q?swF9IGg9ECrbz9nMCHlsJLfpI2mx30ZNW5hayzCBt31XXG+D4TfnOiaC7fmq?=
 =?us-ascii?Q?1Tm13F0VQmqBh3ayc8PZvsV6fJuHjQCwwXbGuuGrOVSiIl7yvjWHIquf0B0G?=
 =?us-ascii?Q?5r5JjR+SPeMufKDTOJa2zU/hqjPgOSWtogZ3XqIMjL+v9ceLOWz1zVV82geu?=
 =?us-ascii?Q?49r5HZZi3wcPNaSY3DpUsYU4Y46D6Q0znXvYTv1RFJS21mEgh3aqJxYZlgnb?=
 =?us-ascii?Q?ouo8CN3cCRICG2rzYd1IKwruNPI89Udtwh447ypM+5tllN/8QuS1C0rnKfYo?=
 =?us-ascii?Q?/bI63kbLq1fM++j+fkAhZ6pZ6Zvl40b3A0T2YLroaKJF4EIxfjV27Ilel2nd?=
 =?us-ascii?Q?adflSCYrI+SmWmeBGIohs/oGba2Sro+Ot+O3JTIffne8xeSgu6ICpcgMzpL3?=
 =?us-ascii?Q?P8NzdXZ/n6lbfCnN7Dn3nOlQ2Afqja33gKz84A13N7/Snat13F1/b0wiPW08?=
 =?us-ascii?Q?FdGsJ/rmvpbfs0cBbO407ataW+lQAJt887S+WG1z5GDpuB8nNp7NBtgAhMtw?=
 =?us-ascii?Q?SvuHUTfyHhUbblVKgwv7oehFczjV69wlxVNbAQHqAyNVjMivBMIuwK5XD8d2?=
 =?us-ascii?Q?YJt7X35JVnfwlogSZKJ+dCmqHZxMHWoxGdPR2O9Y4vIR5OaGjbWozVj6/9qM?=
 =?us-ascii?Q?5FOKepHJkzl3v3hEVnd2wFgeiK/Sf1ShBD4LKPkN81SmzbNbkDqdZQvrYu8M?=
 =?us-ascii?Q?ZmMw3VNlv18g1JRhONwaOXfLn444kQCWTldnAvRuwUznZqXqcdQG6kybn/Ia?=
 =?us-ascii?Q?5ELiVcJVHxm16rwg0vHLgWguE6pvOnz1o4p45/s8HyUoI3qSIoVoVKHIGSWA?=
 =?us-ascii?Q?egfiyzUZWZL+/FwmJWLqTL+Aeg2gxN5F3y6MDi3bwQ1ozy8K5N3J4a5QpMtO?=
 =?us-ascii?Q?CB+9fQDmG7yRex9L5y5xKVbjL6OEKE0Lpw/mpasbSZ0OdJ6eLkGL9DUCErvk?=
 =?us-ascii?Q?2pc0nNASKfzpyB1vwogsWDxxVy5kyGMtwkPx7/fZ3HrRw0DJz0sSM+oLC/CG?=
 =?us-ascii?Q?na4ozyCOVq6Hw6KP3Mrk5MGKIhhITMfkKcnu4OYXd2h0tZ99vDXe?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2ad84eb-6fe0-4a3b-ff01-08df51d58bac
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:09:32.5127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ud2Bz59/6ssfGT2m5xti8WiJBRZWMbf0iKQxzON1NZ5XuZxWebmX7TYtwNVRMW7fjwb0983rAdv8vgvrdpvDyMXF9gBIi5IW1UuYE+GXMRPT6wCQEodigErOO1WV8KHN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11763
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Current SoCs only implement VFT version 0, but future versions may
extend the table with a different buffer layout and size. Today struct
vft_cfge_data is the hardware CFGE structure, so callers must know the
wire format and open-code endianness conversions. This interface is
hard to extend: once a new version changes the buffer layout or size,
updating the callers becomes cumbersome.

Add a version-agnostic struct vft_entry_data that uses native CPU types
and also carries the VLAN ID, and move the wire structure into
ntmp_private.h to keep it internal to the NTMP layer. Add a struct
ntmp_tbl_ops instance holding the buffer size and a pack() callback, and
select it via ntmp_get_vft_ops(), following the MAFT, IPFT and FDBT
tables.

Reshape the VFT interface around the logical config. ntmp_vft_add_entry()
and ntmp_vft_update_entry() now take a struct vft_entry_data pointer
instead of a VLAN ID and a separate cfge pointer. Note that the command
in ntmp_vft_add_entry() has been changed NTMP_CMD_AQ. This allows the
NETC switch driver to track the ID of each entry and access thoes entries
using the entry ID match method.

A future version can then be added within the NTMP layer by providing
its wire structure, pack helper and ops instance. Callers may still need
small adjustments, but they no longer deal with the wire format or
endianness.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/dsa/netc/netc_main.c              |  83 +++++-------
 drivers/net/dsa/netc/netc_switch.h            |   3 +-
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 120 ++++++++++++++----
 .../ethernet/freescale/enetc/ntmp_private.h   |  17 +++
 include/linux/fsl/ntmp.h                      |  25 ++--
 5 files changed, 161 insertions(+), 87 deletions(-)

diff --git a/drivers/net/dsa/netc/netc_main.c b/drivers/net/dsa/netc/netc_main.c
index 9573672d65a3f..ce29b586f3c13 100644
--- a/drivers/net/dsa/netc/netc_main.c
+++ b/drivers/net/dsa/netc/netc_main.c
@@ -43,7 +43,7 @@ netc_lookup_vlan_entry(struct netc_switch *priv, u16 vid)
 	struct netc_vlan_entry *entry;
 
 	hlist_for_each_entry(entry, &priv->vlan_list, node)
-		if (entry->vid == vid)
+		if (entry->data.vid == vid)
 			return entry;
 
 	return NULL;
@@ -699,18 +699,17 @@ static u32 netc_available_port_bitmap(struct netc_switch *priv)
 
 static int netc_add_standalone_vlan_entry(struct netc_switch *priv)
 {
-	u32 bitmap_stg = VFT_STG_ID(0) | netc_available_port_bitmap(priv);
-	struct vft_cfge_data *cfge;
-	u16 cfg;
+	struct vft_entry_data *entry;
 	int err;
 
-	cfge = kzalloc_obj(*cfge);
-	if (!cfge)
+	entry = kzalloc_obj(*entry);
+	if (!entry)
 		return -ENOMEM;
 
-	cfge->bitmap_stg = cpu_to_le32(bitmap_stg);
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
-	cfge->fid = cpu_to_le16(NETC_STANDALONE_PVID);
+	entry->vid = NETC_STANDALONE_PVID;
+	entry->bitmap_stg = VFT_STG_ID(0) | netc_available_port_bitmap(priv);
+	entry->et_eid = NTMP_NULL_ENTRY_ID;
+	entry->fid = NETC_STANDALONE_PVID;
 
 	/* For standalone ports, MAC learning needs to be disabled, so frames
 	 * from other user ports will not be forwarded to the standalone ports,
@@ -720,16 +719,15 @@ static int netc_add_standalone_vlan_entry(struct netc_switch *priv)
 	 * MFO_NO_MATCH_DISCARD, so the frames will be discarded rather than
 	 * flooding to other ports.
 	 */
-	cfg = FIELD_PREP(VFT_MLO, MLO_DISABLE) |
-	      FIELD_PREP(VFT_MFO, MFO_NO_MATCH_DISCARD);
-	cfge->cfg = cpu_to_le16(cfg);
+	entry->cfg = FIELD_PREP(VFT_MLO, MLO_DISABLE) |
+		     FIELD_PREP(VFT_MFO, MFO_NO_MATCH_DISCARD);
 
-	err = ntmp_vft_add_entry(&priv->ntmp, NETC_STANDALONE_PVID, cfge);
+	err = ntmp_vft_add_entry(&priv->ntmp, entry);
 	if (err)
 		dev_err(priv->dev,
 			"Failed to add standalone VLAN entry\n");
 
-	kfree(cfge);
+	kfree(entry);
 
 	return err;
 }
@@ -1385,7 +1383,7 @@ static int netc_add_vlan_egress_rule(struct netc_switch *priv,
 	if (err)
 		goto clear_ett_gid;
 
-	entry->cfge.et_eid = cpu_to_le32(ett_eid);
+	entry->data.et_eid = ett_eid;
 	entry->ect_gid = ect_gid;
 
 	return 0;
@@ -1407,7 +1405,7 @@ static void netc_delete_vlan_egress_rule(struct netc_switch *priv,
 	struct ntmp_user *ntmp = &priv->ntmp;
 	u32 ett_eid, ett_gid;
 
-	ett_eid = le32_to_cpu(entry->cfge.et_eid);
+	ett_eid = entry->data.et_eid;
 	if (ett_eid == NTMP_NULL_ENTRY_ID)
 		return;
 
@@ -1427,8 +1425,8 @@ static int netc_port_update_vlan_egress_rule(struct netc_port *np,
 {
 	bool untagged = !!(entry->untagged_port_bitmap & BIT(np->dp->index));
 	u32 num_ports = netc_num_available_ports(np->switch_priv);
-	u32 ett_eid = le32_to_cpu(entry->cfge.et_eid);
 	struct netc_switch *priv = np->switch_priv;
+	u32 ett_eid = entry->data.et_eid;
 	u32 ect_eid = NTMP_NULL_ENTRY_ID;
 	int err;
 
@@ -1447,7 +1445,7 @@ static int netc_port_update_vlan_egress_rule(struct netc_port *np,
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to update VLAN %u egress rule on port %d\n",
-			entry->vid, np->dp->index);
+			entry->data.vid, np->dp->index);
 		return err;
 	}
 
@@ -1462,20 +1460,15 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	u32 index = np->dp->index;
-	u32 bitmap_stg;
 	int err;
-	u16 cfg;
 
 	entry = kzalloc_obj(*entry);
 	if (!entry)
 		return -ENOMEM;
 
-	entry->vid = vid;
 	entry->ect_gid = NTMP_NULL_ENTRY_ID;
-
-	bitmap_stg = BIT(index) | VFT_STG_ID(0);
+	entry->data.bitmap_stg = BIT(index) | VFT_STG_ID(0);
 	/* If the VID is a VLAN-unaware PVID, the CPU port needs to be
 	 * a member of this VLAN.
 	 */
@@ -1483,18 +1476,15 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 	    vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges)) {
 		struct dsa_port *cpu_dp = np->dp->cpu_dp;
 
-		bitmap_stg |= BIT(cpu_dp->index);
+		entry->data.bitmap_stg |= BIT(cpu_dp->index);
 	}
 
-	cfg = FIELD_PREP(VFT_MLO, MLO_HW) |
-	      FIELD_PREP(VFT_MFO, MFO_NO_MATCH_FLOOD);
-
-	cfge = &entry->cfge;
-	cfge->et_eid = cpu_to_le32(NTMP_NULL_ENTRY_ID);
-	cfge->bitmap_stg = cpu_to_le32(bitmap_stg);
-	cfge->fid = cpu_to_le16(vid);
-	cfge->cfg = cpu_to_le16(cfg);
-	cfge->eta_port_bitmap = cpu_to_le32(priv->port_bitmap);
+	entry->data.vid = vid;
+	entry->data.et_eid = NTMP_NULL_ENTRY_ID;
+	entry->data.fid = vid;
+	entry->data.cfg = FIELD_PREP(VFT_MLO, MLO_HW) |
+			  FIELD_PREP(VFT_MFO, MFO_NO_MATCH_FLOOD);
+	entry->data.eta_port_bitmap = priv->port_bitmap;
 
 	if (untagged)
 		entry->untagged_port_bitmap = BIT(index);
@@ -1503,7 +1493,7 @@ static int netc_port_add_vlan_entry(struct netc_port *np, u16 vid,
 	if (err)
 		goto free_vlan_entry;
 
-	err = ntmp_vft_add_entry(&priv->ntmp, vid, cfge);
+	err = ntmp_vft_add_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to add VLAN %u entry on port %d\n",
@@ -1528,9 +1518,10 @@ static bool netc_port_vlan_egress_rule_changed(struct netc_switch *priv,
 					       int port, bool untagged)
 {
 	bool old_untagged = !!(entry->untagged_port_bitmap & BIT(port));
+	u16 vid = entry->data.vid;
 
 	/* VLAN-unaware VIDs have no egress rules, so return 'false' */
-	if (entry->vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges))
+	if (vid >= NETC_VLAN_UNAWARE_PVID(priv->ds->max_num_bridges))
 		return false;
 
 	return old_untagged != untagged;
@@ -1541,7 +1532,6 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	int port = np->dp->index;
 	bool changed;
 	int err = 0;
@@ -1566,12 +1556,11 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 		}
 	}
 
-	cfge = &entry->cfge;
-	if (cfge->bitmap_stg & cpu_to_le32(BIT(port)))
+	if (entry->data.bitmap_stg & BIT(port))
 		goto unlock_vft;
 
-	cfge->bitmap_stg |= cpu_to_le32(BIT(port));
-	err = ntmp_vft_update_entry(&priv->ntmp, vid, cfge);
+	entry->data.bitmap_stg |= BIT(port);
+	err = ntmp_vft_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
 		dev_err(priv->dev,
 			"Failed to update VLAN %u entry on port %d\n",
@@ -1585,7 +1574,7 @@ static int netc_port_set_vlan_entry(struct netc_port *np, u16 vid,
 	return 0;
 
 restore_bitmap_stg:
-	cfge->bitmap_stg &= cpu_to_le32(~BIT(port));
+	entry->data.bitmap_stg &= ~BIT(port);
 	if (changed) {
 		entry->untagged_port_bitmap ^= BIT(port);
 		/* Recover the corresponding ETT entry. It doesn't matter
@@ -1606,7 +1595,6 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 {
 	struct netc_switch *priv = np->switch_priv;
 	struct netc_vlan_entry *entry;
-	struct vft_cfge_data *cfge;
 	int port = np->dp->index;
 	u32 vlan_port_bitmap;
 	int err = 0;
@@ -1617,9 +1605,8 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 	if (!entry)
 		goto unlock_vft;
 
-	cfge = &entry->cfge;
 	vlan_port_bitmap = FIELD_GET(VFT_PORT_MEMBERSHIP,
-				     le32_to_cpu(cfge->bitmap_stg));
+				     entry->data.bitmap_stg);
 	/* If the VID is a VLAN-unaware PVID, we need to clear the CPU
 	 * port bit of vlan_port_bitmap, so that the VLAN entry can be
 	 * deleted if no user ports use this VLAN.
@@ -1646,10 +1633,10 @@ static int netc_port_del_vlan_entry(struct netc_port *np, u16 vid)
 	if (!(vlan_port_bitmap & BIT(port)))
 		goto unlock_vft;
 
-	cfge->bitmap_stg &= cpu_to_le32(~BIT(port));
-	err = ntmp_vft_update_entry(&priv->ntmp, vid, cfge);
+	entry->data.bitmap_stg &= ~BIT(port);
+	err = ntmp_vft_update_entry(&priv->ntmp, &entry->data);
 	if (err) {
-		cfge->bitmap_stg |= cpu_to_le32(BIT(port));
+		entry->data.bitmap_stg |= BIT(port);
 		goto unlock_vft;
 	}
 
diff --git a/drivers/net/dsa/netc/netc_switch.h b/drivers/net/dsa/netc/netc_switch.h
index 3c8dd539ed830..c61d3e3a366a0 100644
--- a/drivers/net/dsa/netc/netc_switch.h
+++ b/drivers/net/dsa/netc/netc_switch.h
@@ -141,10 +141,9 @@ struct netc_fdb_entry {
 };
 
 struct netc_vlan_entry {
-	u16 vid;
 	u32 ect_gid;
 	u32 untagged_port_bitmap;
-	struct vft_cfge_data cfge;
+	struct vft_entry_data data;
 	struct hlist_node node;
 };
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 801e4e7bb8314..9d642dbf5e429 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -524,6 +524,62 @@ static const struct ntmp_tbl_ops *ntmp_get_fdbt_ops(u8 version)
 	}
 }
 
+static void ntmp_vft_pack_v0(const void *entry, void *buf, int access_method)
+{
+	const struct vft_entry_data *e = entry;
+	struct vft_req_ua *req = buf;
+	struct vft_cfge_data *cfge;
+
+	/* Currently, there is no need to support NTMP_AM_ENTRY_ID */
+	if (access_method == NTMP_AM_EXACT_KEY)
+		req->ak.exact.vid = cpu_to_le16(e->vid);
+
+	cfge = &req->cfge;
+	cfge->bitmap_stg = cpu_to_le32(e->bitmap_stg);
+	cfge->fid = cpu_to_le16(e->fid);
+	cfge->cfg = cpu_to_le16(e->cfg);
+	cfge->eta_port_bitmap = cpu_to_le32(e->eta_port_bitmap);
+	cfge->et_eid = cpu_to_le32(e->et_eid);
+}
+
+static void ntmp_vft_unpack_v0(const void *buf, void *entry, bool only_eid)
+{
+	const struct vft_resp_query *resp = buf;
+	const struct vft_cfge_data *cfge;
+	struct vft_entry_data *e = entry;
+
+	e->entry_id = le32_to_cpu(resp->entry_id);
+	if (only_eid)
+		return;
+
+	e->status = le32_to_cpu(resp->status);
+	e->vid = le16_to_cpu(resp->vid);
+
+	cfge = &resp->cfge;
+	e->bitmap_stg = le32_to_cpu(cfge->bitmap_stg);
+	e->fid = le16_to_cpu(cfge->fid);
+	e->cfg = le16_to_cpu(cfge->cfg);
+	e->eta_port_bitmap = le32_to_cpu(cfge->eta_port_bitmap);
+	e->et_eid = le32_to_cpu(cfge->et_eid);
+}
+
+static const struct ntmp_tbl_ops vft_ops_v0 = {
+	.req_ua_len = sizeof(struct vft_req_ua),
+	.resp_query_len = sizeof(struct vft_resp_query),
+	.pack = ntmp_vft_pack_v0,
+	.unpack = ntmp_vft_unpack_v0,
+};
+
+static const struct ntmp_tbl_ops *ntmp_get_vft_ops(u8 version)
+{
+	switch (version) {
+	case NTMP_TBL_V(0):
+		return &vft_ops_v0;
+	default:
+		return NULL;
+	}
+}
+
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
@@ -1200,43 +1256,51 @@ EXPORT_SYMBOL_GPL(ntmp_fdbt_delete_port_dynamic_entries);
  * ntmp_vft_set_entry - add an entry into the VLAN filter table or update
  * the configuration element data of the specified VLAN filter entry
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cmd: command type, NTMP_CMD_ADD or NTMP_CMD_UPDATE
- * @cfge: configuration element data
+ * @cmd: command type, NTMP_CMD_AQ or NTMP_CMD_UPDATE
+ * @entry: the entry data, entry->vid selects the VLAN filter entry and
+ * the configuration element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
-			      const struct vft_cfge_data *cfge)
+static int ntmp_vft_set_entry(struct ntmp_user *user, int cmd,
+			      struct vft_entry_data *entry)
 {
+	u8 version = user->tbl_ver[NTMP_VFT_ID];
+	const struct ntmp_tbl_ops *ops;
 	struct netc_swcbd swcbd;
-	struct vft_req_ua *req;
 	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
+	void *buf;
 	u32 len;
 	int err;
 
-	if (cmd != NTMP_CMD_ADD && cmd != NTMP_CMD_UPDATE)
-		return -EINVAL;
+	ops = ntmp_get_vft_ops(version);
+	if (!ops)
+		return -EOPNOTSUPP;
 
-	swcbd.size = sizeof(*req);
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, (void **)&req);
+	swcbd.size = max(ops->req_ua_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
 	if (err)
 		return err;
 
 	/* Request data */
-	ntmp_fill_crd(&req->crd, user->tbl_ver[NTMP_VFT_ID],
-		      0, NTMP_GEN_UA_CFGEU);
-	req->ak.exact.vid = cpu_to_le16(vid);
-	req->cfge = *cfge;
+	ntmp_fill_crd(buf, version, 0, NTMP_GEN_UA_CFGEU);
+	ops->pack(entry, buf, NTMP_AM_EXACT_KEY);
 
 	/* Request header */
-	len = NTMP_LEN(swcbd.size, NTMP_STATUS_RESP_LEN);
+	len = NTMP_LEN(ops->req_ua_len, ops->resp_query_len);
 	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, NTMP_VFT_ID,
 			      cmd, NTMP_AM_EXACT_KEY);
 
 	ntmp_select_and_lock_cbdr(user, &cbdr);
 	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
+	if (err)
+		goto unlock_cbdr;
+
+	if (cmd == NTMP_CMD_AQ)
+		ops->unpack(buf, (void *)entry, true);
+
+unlock_cbdr:
 	ntmp_unlock_cbdr(cbdr);
 
 	return err;
@@ -1245,21 +1309,22 @@ static int ntmp_vft_set_entry(struct ntmp_user *user, u16 vid, int cmd,
 /**
  * ntmp_vft_add_entry - add an entry into the VLAN filter table
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->vid is the VLAN ID and the configuration
+ * element data provides the values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_vft_add_entry(struct ntmp_user *user, u16 vid,
-		       const struct vft_cfge_data *cfge)
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_vft_set_entry(user, vid, NTMP_CMD_ADD, cfge);
+	err = ntmp_vft_set_entry(user, NTMP_CMD_AQ, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to add %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), vid, ERR_PTR(err));
+			ntmp_table_name(NTMP_VFT_ID), entry->vid,
+			ERR_PTR(err));
 
 	return err;
 }
@@ -1269,21 +1334,22 @@ EXPORT_SYMBOL_GPL(ntmp_vft_add_entry);
  * ntmp_vft_update_entry - update the configuration element data of the
  * specified VLAN filter entry
  * @user: target ntmp_user struct
- * @vid: VLAN ID
- * @cfge: configuration element data
+ * @entry: the entry data, entry->vid selects the VLAN filter entry and
+ * the configuration element data provides the new values
  *
  * Return: 0 on success, otherwise a negative error code
  */
-int ntmp_vft_update_entry(struct ntmp_user *user, u16 vid,
-			  const struct vft_cfge_data *cfge)
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  struct vft_entry_data *entry)
 {
 	int err;
 
-	err = ntmp_vft_set_entry(user, vid, NTMP_CMD_UPDATE, cfge);
+	err = ntmp_vft_set_entry(user, NTMP_CMD_UPDATE, entry);
 	if (err)
 		dev_err(user->dev,
 			"Failed to update %s entry, vid: %u, err: %pe\n",
-			ntmp_table_name(NTMP_VFT_ID), vid, ERR_PTR(err));
+			ntmp_table_name(NTMP_VFT_ID), entry->vid,
+			ERR_PTR(err));
 
 	return err;
 }
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index f75129af40606..d75cde81f81cf 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -291,6 +291,15 @@ struct fdbt_resp_query {
 	u8 resv[3];
 };
 
+/* VLAN Filter Table Configuration Element Data */
+struct vft_cfge_data {
+	__le32 bitmap_stg;
+	__le16 fid;
+	__le16 cfg;
+	__le32 eta_port_bitmap;
+	__le32 et_eid;
+};
+
 /* Access Key Format of VLAN Filter Table */
 struct vft_ak_exact {
 	__le16 vid; /* bit0~11: VLAN ID, other bits are reserved */
@@ -316,6 +325,14 @@ struct vft_req_qd {
 	union vft_access_key ak;
 };
 
+struct vft_resp_query {
+	__le32 status;
+	__le32 entry_id;
+	__le16 vid; /* KEYE_DATA */
+	__le16 resv;
+	struct vft_cfge_data cfge;
+};
+
 /* Egress Treatment Table Request Data Buffer Format of Update and Add
  * actions
  */
diff --git a/include/linux/fsl/ntmp.h b/include/linux/fsl/ntmp.h
index 411a3f67c0268..202fd49ac8933 100644
--- a/include/linux/fsl/ntmp.h
+++ b/include/linux/fsl/ntmp.h
@@ -196,14 +196,19 @@ struct fdbt_entry_data {
 #define FDBT_ACT_FLAG		BIT(7)
 };
 
-struct vft_cfge_data {
-	__le32 bitmap_stg;
+struct vft_entry_data {
+	u16 vid;
+	u32 status; /* resume entry ID */
+	u32 entry_id; /* hardware assigns entry ID */
+
+	/* CFGE_DATA */
+	u32 bitmap_stg;
 #define VFT_PORT_MEMBERSHIP	GENMASK(23, 0)
 #define VFT_STG_ID_MASK		GENMASK(27, 24)
 #define VFT_STG_ID(g)		FIELD_PREP(VFT_STG_ID_MASK, (g))
-	__le16 fid;
+	u16 fid;
 #define VFT_FID			GENMASK(11, 0)
-	__le16 cfg;
+	u16 cfg;
 #define VFT_MLO			GENMASK(2, 0)
 #define VFT_MFO			GENMASK(4, 3)
 #define VFT_IPMFE		BIT(6)
@@ -212,9 +217,9 @@ struct vft_cfge_data {
 #define VFT_SFDA		BIT(10)
 #define VFT_OSFDA		BIT(11)
 #define VFT_FDBAFSS		BIT(12)
-	__le32 eta_port_bitmap;
+	u32 eta_port_bitmap;
 #define VFT_ETA_PORT_BITMAP	GENMASK(23, 0)
-	__le32 et_eid;
+	u32 et_eid;
 };
 
 struct ett_cfge_data {
@@ -300,10 +305,10 @@ int ntmp_fdbt_search_port_entry(struct ntmp_user *user, int port,
 int ntmp_fdbt_update_activity_element(struct ntmp_user *user);
 int ntmp_fdbt_delete_ageing_entries(struct ntmp_user *user, u8 act_cnt);
 int ntmp_fdbt_delete_port_dynamic_entries(struct ntmp_user *user, int port);
-int ntmp_vft_add_entry(struct ntmp_user *user, u16 vid,
-		       const struct vft_cfge_data *cfge);
-int ntmp_vft_update_entry(struct ntmp_user *user, u16 vid,
-			  const struct vft_cfge_data *cfge);
+int ntmp_vft_add_entry(struct ntmp_user *user,
+		       struct vft_entry_data *entry);
+int ntmp_vft_update_entry(struct ntmp_user *user,
+			  struct vft_entry_data *entry);
 int ntmp_vft_delete_entry(struct ntmp_user *user, u16 vid);
 int ntmp_ett_add_entry(struct ntmp_user *user, u32 entry_id,
 		       const struct ett_cfge_data *cfge);
-- 
2.34.1


