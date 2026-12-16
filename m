Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55C3606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 16:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=J0fKlRyC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqK3t6WkBz3cfn;
	Thu, 17 Dec 2026 03:23:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797438234;
	cv=pass; b=CWHMppsxBHsQmfC1iUolZwauMRyQP4TdL1lN27lABXNrLWkQs6fM+Dl4SDzzBeheXpDBKLG1jNgd4GX3Qiu+F3ckdgcr2AKg2AfKmjjlboWm7GFN9GN2E7gEfOHY0y0D0bJDhl0zgmfiex+TOt0Kw/65l4D+sE9Q2gZdRwsUEj4Ry9RIY4RxFTlWy2SJC0G681reR0fdbttAezGHxXX7+cju0jB1RxvdZBq55em3hWNyXtZ7ScXxAPMI+94PIFwt3bBlpTF0YKPUCscxO6wjxp7tS7gDUd0fZBf7YOWSchLvsdizxwVDrhTPr4AOIEDAt1rmVO7XaOR8BT0tAA65mw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797438234; c=relaxed/relaxed;
	bh=XJy8vZ5X72hn10hiseq9NYB++D8horIAKFoVx2XlEbE=;
	h=Date:From:To:Cc:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:MIME-Version; b=jnHiddoqlPZWXR1wmiNJzk8wMHgnam0mWJtvPNW74b+gatEgH8pz1h2zBb77Gx9ummxeYK9G/LIqftm+vTV73fpNvf6msNJAZuM0+pZI6xvdkSEOxlttZ++hu76zHAf+Ngp0MqLvFQzuGVkNgQOPS1oi65e4EfZkfjHyqr6lSwBBQE4mNqrG81mCpL7IkfMmarF2zNyIbt1ZA69m4FvnEwCmXAVfc8/KFw7JBHGmDGUNMuCh1I6Knq0g4LSe1j8stHh2jYqOn6E9je7lv+SJIGRsrsIGDU+jylyGN31Bb/3ujJsUeYdtlr5TAf24g3NJnImQp2L2m3F8jl/ll/oDbQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=J0fKlRyC; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=J0fKlRyC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=frank.li@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqK3s4Rscz3cds
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 03:23:53 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bOlHO+8FzTOI5HagYAYwQRe8e+BYDUrmvSl6VpYFOLAsX4igvNwmGxYnLCL9Df7CU7yGSnldYJE3u/xdW6DoLJEr1WgfT/m9/UbcdJksT2x13+XK+d3R+jGB6dPetHBZvnMfVVH5hyvjllg5tozml1FOjlqrrwzAbdxoFsdO3cI9BRp0aRcqnCzwNzXJQquiQ2YwRkemZ9QgbOmP5S/dDw/erGVbBrtrzIWq3qmkN6BQKFHxeql2VF1kl6EHzIrDuZw8K/49T9qJHr7QwrGr2Qu7H3lAnjLVK2pL4YLCP9RqdDW0ZJnYAc02yxmRR94cd1/7mhlAQ3+LDC26yF/kyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XJy8vZ5X72hn10hiseq9NYB++D8horIAKFoVx2XlEbE=;
 b=c/tkOsWf6ifEqU3jTGFHI5/la2E965KlOpWJirOlbiYngMbR/U0Svze1hFRknWFX81ydMUb9imR0M8KBhgaSFJ5FXxcRHXsQMvaLZzIzPsNXoJeTW0o/YDWQN2c8sWW0BENfRliAv1fQnaLOeosojWW8xXE0bT4IyzhoZvfreWipDi+DSxs3im7AhKdEYjGjjGKSIswtirqbXV77DXyuhdtY095GToA4O6rAhiefidZeiln/B+ZanNUrahtn/ksS97TeCh+y9ECBCdeKNF7G3EM8e0OzEpjMW3T1Hb8vMTGxK5/DmpNfaAb3pqV7Ts2D92qzphd1fsPIVQi/4w/KEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XJy8vZ5X72hn10hiseq9NYB++D8horIAKFoVx2XlEbE=;
 b=J0fKlRyC/Hsk5a3PUyIirTE48ZyUu215QHjSxgPzXOR+xVQJPpqyc5pbKesOOLJFi4Xp+cq8FZD7sssHFfhctAer+DxcTttq0qEL/xG//dluBEXtwNdYnt/PqDxS5qQbdV/y9T/aLg9JTiXxL2WQPYapCANcix8xfI+I6ut0xLM5QlgSGbU4W3UoV++NGqSvhYNG7vWDB719MvyEC2447j2ZSSjx23na/tVdNo3S8xlAgC56+MmS8esqOQPF+DgLLQkxQZNeZiYmCg8m1X7aWvjtTkdpwXTsmNjBWS4xfd4Hrs0LOBmLlrrSX+lRAXW8Er+weOBIuCPz9HX79UlLfA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB11867.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 16:23:35 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 16:23:35 +0000
Date: Wed, 16 Dec 2026 10:23:27 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Minwoo Choi <binast.c@proton.me>
Cc: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] ASoC: fsl: imx-rpmsg: Release codec OF node after card
 teardown
Message-ID: <ayK6_5f4ucW7SgDk@SMW015318>
References: <BBvyHAMYgveeNEeXY7pj48ExWZevWszFG9UeTmTUGTdlrjEb7yrBaHBAWVerxhh0bzgY_8vkLRp2Csic5M8i37od6DOYy-1rVImzzMdcLoA=@proton.me>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <BBvyHAMYgveeNEeXY7pj48ExWZevWszFG9UeTmTUGTdlrjEb7yrBaHBAWVerxhh0bzgY_8vkLRp2Csic5M8i37od6DOYy-1rVImzzMdcLoA=@proton.me>
X-ClientProxiedBy: CPH1EPF00000541.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::655) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB11867:EE_
X-MS-PublicTrafficType: Email
client-request-id: 56c0f1dc-1ccf-4969-a5cf-5e644c83ef8d
request-id: 088d029f-5167-43cf-301b-08df5b90eece
X-MS-Office365-Filtering-Correlation-Id: 088d029f-5167-43cf-301b-08df5b90eece
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|366016|1800799024|7416014|11063799006|261021121427099003|261022105027099003|261026121527099003|261026140227099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PVK61QYMTyzrwDfp4x++nYQDou0TRaxZ8cSojfqIU37KGrq/NGsTVpe7lO+OsPwmVOt8mR/sLLK3En6QQ61NV9ovpqK/Rqi6KIwFBapszVb6ygB1zmacK/vqfYLYxQ5oPK35l1vydHGiBnhYdSfPkIK2HKt4NLiHOc2gAg7LLANgJYYX19P13ec4bidp5RCy+HkRI4zrHYRxcKEfQqfgc/kC2tAnrKvvEH9dPjbsWc/6xwpuKzqYgrk1Q4xx4pz02mOoYqrS75epZQRWozViWhNmzkhkiiBqDD0V3uCY8eHQtgMjjmuQFzI31HE5sRRvQ1RTM5u5v4oJZl1wgZxdz0J42qT7z7BOJbVzy40d7hEuVqPCWEmb83H7IvvLJ9G+zn6LM54EbupTrFHTH734xSbIgDBLaUwLhFfnjbuZ4OFEOcq3AZqO4kTg8yF3Ua8ckea16hLZdDhMOs1ZW+gBUUP44WbNtg4agIm5wkt33yHkEswJA2AKOeFL/c6jvCT/Sg05z2MERtRTwdULAj4BdF7splkhzxb3DFqcpeFHxq5AE5JYKCg1Rre6ofTOgGv/rK9bmClVQOiCp2SCiAxCFYOWGU134igxoy19T+4axs9U1BuK8nJIr88we8Mf0aKvaGGhzxcwyxAZu7L9f/d4zqFBO2oAji0doOVbEY53iyI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(366016)(1800799024)(7416014)(11063799006)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?i4eYrOjT39VEzwdpTF0X63SEt+TjJILEoD41FQGZvQB1PCGqWAxEmnUbe+VY?=
 =?us-ascii?Q?1cG4T8DOu+h6PREik5JIH1SwA2Yw8gkFcVHG5mywZAMNHxkWk+1F/L1C3oH9?=
 =?us-ascii?Q?7of17MnJGVWodL19ln7el8znYH/9iBRZOocBecBd4tFd6oI64eJfjzqCdqh/?=
 =?us-ascii?Q?yYmF06Vb2QLx3lC0mKNqh+qZZjdFr3RA+1Pz94AGKfJXKn+7MliqblyWXcA6?=
 =?us-ascii?Q?j4ia3M8CpCE7XgN2ima+Gefrs1lLbbwCvMMbJmRKwntrwkx8wj9bkefVOGPO?=
 =?us-ascii?Q?w26kQ6y0NYU5ZZdHRn74jmMvW+QorZOtjaskY8hRL9sSyDRFv+DuXOP26kSb?=
 =?us-ascii?Q?6s3lX0t5vFkIG2EEZRbBmZbmHb8Cd8weLcTszRdTUJsQoOPWdLoeXgHLrtNy?=
 =?us-ascii?Q?CfRAVbukZFYLRDXBRlZyYfvwyBZw2/EkDxBX2OMTVRWbC0ZPI5x7TAvMEzV+?=
 =?us-ascii?Q?DRxJvFjVxDmOFb5onbgEGG/n57uSet+28MhHFSWN4lg3QPRLmWtaKbjBURKA?=
 =?us-ascii?Q?nRho+p5vOib4NZZ902/9d7HQNCxLQvZEAQA8aylI8SK+4YFFRAdRZJZEEmuK?=
 =?us-ascii?Q?zgNQCPVwCNi6Z+L5KeJ5iKYlDgRX9AFcy/8oz7rIN+6TrV9O0qUaTP3UH32s?=
 =?us-ascii?Q?V+cQ9k6Flaf5lkwA+z4kSxUuvYj34VawYWVJ79ChV5IHqatoE9Qfe4YvxLW6?=
 =?us-ascii?Q?4Y1knUt1p5Yjq3qPOfRpqj64Rl2tyjn+l1aVagKX/8tqeER4Tn3gKseHnIfC?=
 =?us-ascii?Q?fUBt7YoiEYx1rVsaZ8tKN8FLm6jMoajW3J19mzROAzGyitlaLjlIGslOlhSD?=
 =?us-ascii?Q?uTfhV3dCYK/UXMPZVEPAnVCyRRGGdS0hEJQa35Bb8eL10rLDAYFPxVDZ/jiz?=
 =?us-ascii?Q?u2tE7otbfUI8xAfDmYRk30Mre2sQYcH6cdDxPleihEjw2B6roaHVk+22bQtz?=
 =?us-ascii?Q?TTAxzW01eSr5SnqigXNz4noXBu4C0b3OhMvWkJ349DuqgKJHqLS4KIviCzQD?=
 =?us-ascii?Q?8vng/Lu78j4O67kyweRix1hKndXHUrqHrm8opkGoznYI/+3yPJx7wqPswfGK?=
 =?us-ascii?Q?pjv8x9DnSSwJdQ1RfmPwe9ihqTvIpX6w/j/b6/DyIlepLs6OINgcRakOdGsD?=
 =?us-ascii?Q?FV5y4598PGtVL6ApoXfehBCRBl2Bo161lu2x7HcmKySjzfiqWRUZkVJzxdno?=
 =?us-ascii?Q?fgVluQsMELnxd2edDDUVsxYhcPwthJGF+kEqyCwgBDs3IhmUTYLhWaQMnBA1?=
 =?us-ascii?Q?VpJIZM0Q9s436RtnqjhAwkRmD3Urw79R0hfdLRM1mmX1AJ/gF7bgZkCLGcTp?=
 =?us-ascii?Q?DJR8+r0a9vnQMAf9KJuiLlExq5BvAvduRuE1qwJszmslETLyq/0opbtCDAR/?=
 =?us-ascii?Q?zmbJPPUtejKigw9i0paT6hZuWPrdRQ7U7sAaXKw3Q4ofNj5LJW3bdJ4JX/WX?=
 =?us-ascii?Q?xKIzL8R6RsxoqSJZxYls9hS5TcqV4HUOqub0ToWPjJ5lufvVq0QjEM9rBX46?=
 =?us-ascii?Q?uJRM5xwIl9erR7Ze0ZHFAZRX0OrLa2PI7oCiROplUTUaEn4RiY7RCP0hsw86?=
 =?us-ascii?Q?g421tsK61qno4oENRXp1N6ky+kUiDqsTcxX8Rq+D8/ZYG63gTqsUoFxFcm6k?=
 =?us-ascii?Q?CI8deMoihypFYXfDpaUwsvQBOSB9GmUoU7T+d7lVWJuRQhXvq2e8ab9w3n3d?=
 =?us-ascii?Q?zaAxklil8PZLrcPNUQhjNFbZV7u+03m7+2ufajD3oTo0+Pwp3iIT7JBafbpE?=
 =?us-ascii?Q?pMAwKZcI+pwZ7csaoSi5LfR0DtmKjMDSE0i8dSogNIs8HqR9h8G6?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 088d029f-5167-43cf-301b-08df5b90eece
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:23:35.2137
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q4YpEkbysUcRY9EtW5GF6UsFHuLu9SQsLDbVGV1cIcRrNE5HFeKme4IFeaSLWal47OVIKQZFHR8eWbqxNpDJAY5no2d0uTxX8JcKf7KJvFuKGiZPMT0UkDqizXuRmT+v
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11867
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 01:58:19PM +0000, Minwoo Choi wrote:
> [You don't often get email from binast.c@proton.me. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> The RPMsg machine driver retains a referenced codec node after phandle
> parsing. A deferred codec lookup and normal card removal both leave that
> reference behind.
>
> Register a managed node put before card registration. The node remains
> available to the DAI link until the card is torn down. A QEMU KUnit test
> checks the deferred lookup path.
>
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.

Move it after ---, just let maintainer know thats. Needn't record in
commit message

Frank

>
> Fixes: 39f8405c3e50 ("ASoC: imx-rpmsg: Add machine driver for audio base on rpmsg")
>
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  sound/soc/fsl/imx-rpmsg.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/sound/soc/fsl/imx-rpmsg.c b/sound/soc/fsl/imx-rpmsg.c
> index f6a2633bb812d26b705db4a4a233350044fd4f5d..bab0417ed447aaeff06e28d178686b144ae8b7ce 100644
> --- a/sound/soc/fsl/imx-rpmsg.c
> +++ b/sound/soc/fsl/imx-rpmsg.c
> @@ -23,6 +23,11 @@ struct imx_rpmsg {
>         struct simple_util_jack hp_jack;
>  };
>
> +static void imx_rpmsg_put_codec_node(void *data)
> +{
> +       of_node_put(data);
> +}
> +
>  static struct dev_pm_ops lpa_pm;
>
>  static const struct snd_soc_dapm_widget imx_rpmsg_dapm_widgets[] = {
> @@ -210,6 +215,12 @@ static int imx_rpmsg_probe(struct platform_device *pdev)
>         } else {
>                 struct clk *clk;
>
> +               /* Keep the node until the card using the codec is unregistered. */
> +               ret = devm_add_action_or_reset(&pdev->dev,
> +                                              imx_rpmsg_put_codec_node, args.np);
> +               if (ret)
> +                       goto fail;
> +
>                 ret = snd_soc_get_dlc(&args, data->dai.codecs);
>                 if (ret) {
>                         dev_err(&pdev->dev, "Unable to get codec_dai_name\n");
>
> base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
> --
> 2.54.0 (Apple Git-157)
>
>
>

