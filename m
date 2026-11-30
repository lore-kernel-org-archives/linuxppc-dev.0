Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EF5606A33E
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 01:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YoqEVh1f
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd6YG0LmPz2ySV;
	Mon, 30 Nov 2026 12:55:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796003729;
	cv=pass; b=UaAbyLCoYNvZOUc/G8lGRgdCdRUVmRbKur0vZSYCk46Yk54DjI7+Qxba7LdMTWK57JKR+PGuzv2NNdAozfnl5ppgAozDSNoogvXD4mLCut9p2szY5igglhuzadnwRrKr4TxJUryIOiCS6xSGNgyz0qojGVhDd+hewaIznXLVw62ndTalI6RhQ6iKpbdmrF239STDkUNJSCQ4Nlj9GzD2JwI9fwOnP0He1+uOOfI+nGqdDzTgrl9rrVOHLL2aI8XGko1kpiw0fac+67A+rl7FVIhl+smrthQgDYVWIEfgWWl+fHtsg5UJ4/yi7weG+r/jhC02zSlRlGp52vNnAcvxrw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796003729; c=relaxed/relaxed;
	bh=y3HcRCY22MStDnFcHzQlK+eH6063VtsKkY9Y+mHCb/o=;
	h=From:Date:Subject:Content-Type:Message-Id:References:In-Reply-To:
	 To:Cc:MIME-Version; b=ZgQO1JwiQGFfmVC8Pc1P1Bui2zTU4jBo5Z04WDFNq2+LOR8F2dWAAerVRp3kmUadyhdDZq5N0iYpNaxRoWavYnmjN08Y7tAgnAWabLKcTMn+ltSBRVkYnO3JbvpqO2dOhEXzknK3Zy1crZAuCff0/BPmb2q7PX0oHkqXdz7v9BnM1r4dW3YGEi2fdfHPsF2VeNVD56S2DYYGmFjXxykBrlBvx9zV/08r5z/x2d5DjyPXodiwRcPPjOSP+8ZPO9Hnv8Orzr+urUS8ZldaZVxD4wz7Jwqnp14e3tbKIuRmfI8pOJ/BDjDIheQ84jMz6uoQxkT8LrfZoU9c0ehP1gP8Ig==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YoqEVh1f; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=YoqEVh1f;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=chancel.liu@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd6YF1z8wz2yRC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 12:55:29 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xOHQkMlsOFTaNYsX2q4eq/rjRmzWiUITPle5uV7idiOC55UcwoYljKqwwj+7bLNSUf6Qwug3SacuZgHZlKq4yrlvI+Mxozkg1JkF7yxGxecyHzRNQe2QBRh3nqs7gFUyPJFmudtqfVlup3iCfC23nlGN1q0LDEp9IhAb2Km2060xEefbZrDULgKXTDLdMvBxAvOm8hiTQpkJQ1f75vqlrV9g1YIYvfyqyL1cQJ94bwjFS3P4nxXxrM2+Wn1mZ/R8sRiFF1dds703Sq8ISvcr66eG+ZbDf/FdIkmnpfhd2d3dI4uzjvSTJX+JdTsSJWsqBKChHyEA+xeiQIx+kKOp9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y3HcRCY22MStDnFcHzQlK+eH6063VtsKkY9Y+mHCb/o=;
 b=yra4g1DvLE7AvlhAAoBp/lbwfpvUSdE403MJwoasVQGECYaGeolcGLej19KOjsgS5HOiwyY6EOJkCZw7XaeuYqiWyKZPa4fS9j8XtocD3OltOidhLN8dVjxUTa+AQOqro8tFT3ICujkZ2xGudBIYEfTQnb9qpSwVlr2M3IvqIdO558nUewPJ9T2XSdTFLbn8kEy87hSzPyuCTqbPr3tnMWLAFGeQfMF33EhHsdQxi0GWGy7ffdSER/754fjJnUQ0AeCGvvW9Rik2y05buvmFPZVtUO+H3NLZ/ObFQNa1HionXRCwUA6k6MYRb6zcnp3pTzgRvqyjoGTplzk610QkJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y3HcRCY22MStDnFcHzQlK+eH6063VtsKkY9Y+mHCb/o=;
 b=YoqEVh1fnOu6/6PUVs7bhr8m1hPfjRmdk0ltJDmwXs9yIEyohjD6LxcLIM4JPmHwffgEfp8X9UHKOMTPsok1Pfmt04gniJjjwy9yutqHpWsHmi94pqWXYw/T/WhRRAe8/+iDqIl47ufDg0ePoe6dQwRI4pI7Xtu/qTRwz/DqCY7qK8wI0xHiGk2qDDcRRPFQfoBIg0uUp/IvAV8AdkCjHN7X77HuqxtU9En9fi8MgFkesdnl1HVoC5lXdqerlEG8v+6JBXBJHh6ZPfrhngyDZkB6/0T1wVfxGtnEgJWysx1Sh5fF2mozMd1woBWhBmW4oWWNsEtN5Yf2SS4c9YcmTw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20) by VI0PR04MB11540.eurprd04.prod.outlook.com
 (2603:10a6:800:2c7::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:55:23 +0000
Received: from GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994]) by GVXPR04MB10021.eurprd04.prod.outlook.com
 ([fe80::d247:853:3e16:1994%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 01:55:23 +0000
From: Chancel Liu <chancel.liu@oss.nxp.com>
Date: Mon, 30 Nov 2026 10:54:45 +0900
Subject: [PATCH 2/2] ASoC: fsl_mqs: Disable runtime PM on probe failure
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-for-next-v1-2-378732659693@nxp.com>
References: <20261130-for-next-v1-0-378732659693@nxp.com>
In-Reply-To: <20261130-for-next-v1-0-378732659693@nxp.com>
To: Shengjiu Wang <shengjiu.wang@gmail.com>, Xiubo Li <Xiubo.Lee@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Nicolin Chen <nicoleotsuka@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, Chancel Liu <chancel.liu@nxp.com>
X-Mailer: b4 0.14.3
X-ClientProxiedBy: SE2P216CA0051.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:115::9) To GVXPR04MB10021.eurprd04.prod.outlook.com
 (2603:10a6:150:112::20)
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
X-MS-TrafficTypeDiagnostic: GVXPR04MB10021:EE_|VI0PR04MB11540:EE_
X-MS-Office365-Filtering-Correlation-Id: 15fd5d5c-0469-473c-a273-08df4e84feec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|19092799006|1800799024|366016|7416014|376014|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	6BXRReiKu+8GaD7EANf1mbQ6k3IBEMnLynQdTU2/qMmMtguhyf6shdwCmTjUtMF+yXWt2k+oDrX9PhUedh+fC0sOhA8pGm7G46Yy7Df34MlSLFU5WBwQfv4EXiSTc+kafp0FczQWd74WJOI6EgLqCnPeUeTMaCA+M3HJy4+Gy/rF/Kdqn1hF/+jl+ZP6BVu4rJHZDaCzdt1TfYfwYFblmtlkFhJATGPdUeIdjEIenDmsoiYElMiiM/L0sUvWzD2Rmz4+iDS271cDk6xqRcsD3dG9i0TddGvYy9RjOwBb/bxoA3qvXU3uCdEBw05VQn4vXU/y6pNCLrZun5MJsTOCZRcM/qsE9N1zA4qB9tMBAlVAq2t88tFXisqOCo2EeVSvsLbasmcCqLCEhJjtArVfGZJJrCkUfRszHROj+a23p1aQqbWQfAqDc2dvt352pF7wY8KwYfxYZByDmD3wO08a74RgdPqX7KPM778OCuM9TH2M6hvayHHD5cPuSnYuNUt4Kh/Yf8DLX7srLzWd7QuZxdBWzMBb7Sg/IYIHNAkSPpeG84gE6xgBEYOOGO11a3qp2IfVVK43O8YEF/hA5eDqIhtd4RL0QLrkvh1xlWq5H6Ri31WYGBEyt3y00veRW2ObVl261HTWg2iwqqc3FxaaPJdRD5xJh9ZxMDRw6+WDGd0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVXPR04MB10021.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QTlPdDByWUJMR3VBSGRaYnRJS0d4YnBIYk85b2ZhdG5BUGhObTlyUVVqZGF5?=
 =?utf-8?B?WDdnMEdBSWdnY1B1WE56bTY3bEZhSnlFb1p2UmdIS2EwVlFLeXNOQVQwZDdW?=
 =?utf-8?B?aXNodklINlFIVzZMSzJVTXdtVzk0WW9GaVVEVHcwWWM3RkVoZ1J3R1FCdmhX?=
 =?utf-8?B?VEorREJNa2pzTVcvK3A0MjlXYjB4UzRrdGh2MkIzcUtjU2JCeTFlbWNkUk53?=
 =?utf-8?B?aURnK1plTGZzSEt2MUlDNDNiMkd5VjRUV285T05xS21nMUcvc3ZQcVQ1VXo4?=
 =?utf-8?B?eHJDQWdvbkVDMDBsd2tDem9PWVZvc0Rod2RxNzhDVHQ4UjczN2s3YXlnZGly?=
 =?utf-8?B?Q2U3QWdZNnVXWEMzQS9SY3g5R3FMTm15UkdKZU5QMVdSNS85SlF1SDNseG8x?=
 =?utf-8?B?dHZrME1OYzBUQ3A3RXVBVGprNTRkRFJBNWNWWVhxQ3ErM1BpbWpCUEJGbmk3?=
 =?utf-8?B?akdNUy9FVXdRbUFLTnMwZ1RzS0QrQ3c3RHZTbFJrSGZFK0R2eC92Q0R5aFVO?=
 =?utf-8?B?RnRvZEZHRzJLZXpxT0hNWjl6SFBXL2lkeVZwN3J1bDBMdGtsRDBGS2tNbEhN?=
 =?utf-8?B?Vm4xRXd3UWxITWQ3MENBTUdrS1VLRVhBT25KS0l4a0lqOTk1SzN6MUJLRTl6?=
 =?utf-8?B?Q2ZNTWpLYk1pa2JJMlA1ekRvSTZyZHdMd1V1VVM3V1VpdklaTnljcXJrSSt1?=
 =?utf-8?B?NkI2NGd1VUg4VHd6UFBpc1pTWE9PMUlVL09lVC8wcjk1VzF1RlFoOXFQMjJR?=
 =?utf-8?B?bnovVk1UMnFMQ0J6bGlPc1R1MzNoRmlPTnF2UC9Vc3JpQzlESVJzSEZueEI3?=
 =?utf-8?B?N2d4VGRESTltZ0lWYStWdWVHQmtJdEFTRHRlMHczMncvUVpZd0dWcWFWbS9X?=
 =?utf-8?B?Z3VWMlQvb2Zhb3pXdEpqT1RHRmRURGdjQjR3TlZIOVBNcnp2SjBKcmxkK1l4?=
 =?utf-8?B?YlU1Z1ZkZUoycldteXpwNUJHUkVxcUIzaTVtUVlJSkx4M1d0UEk5ZXN0UmJH?=
 =?utf-8?B?R2cxSjllbHBiQW92Qnc3Y0FXaDF0ZVV1ZCs2MDVVdDAxSm5HamI1ZllsL1dh?=
 =?utf-8?B?SVlyQ3JadStiV3haNVppM1pIa0RJT0s5WnNoUllIalhwOUtoVWpJOUtiTFNN?=
 =?utf-8?B?Z1hwTWFSakpQODVqYmRWeWNFemovMVMwQy92ZU5FR0Nic0krZDJuZnl1eUV3?=
 =?utf-8?B?VkVWZzVtczh4dkR5T0IvNitKU3ZwOEpKb0VWS1FJK25SYmVmRjV4bndUYktJ?=
 =?utf-8?B?OUd1VG1KWCtXeGZ4d0ZQQm9XRWhwbjRNWUQrcHF3NmhnZVdMOFpyeTl3Um5W?=
 =?utf-8?B?UzN0YVlwNVlPemZDTkNNL0Z5S0xsZGtkeGxjVFhrei9JOWlJdlBOUjR0WmJj?=
 =?utf-8?B?d2NYaXNoRHk4MU1RK1QwcEVmSm1rdnYxQ3JwM25zVnBJSk9tM2JUUGtnRWZw?=
 =?utf-8?B?Tm1iQ1I2RHNJdjJwT1IwaERieDg3TitTTlNWQlB0WjI1KzZVOE9RNjhnZ3lo?=
 =?utf-8?B?UFJ0RnpBTHRwYUhvSjVaejluTXEzVm4yKzVhWElKUzBCSHVtVlgvUW1sRWRt?=
 =?utf-8?B?N0FCNktkZkhONTRYTFJXdWxhdXVzL1BZVS81R2Ztb3BtM0Z5SHUybktvYk9w?=
 =?utf-8?B?NWZTTkRxTWZSR0NIZU9ZVDEwaFhLRzQ2cWN1WURLTnBKQUdZVXllWHp2ZFlz?=
 =?utf-8?B?Yjh6b1hOYVFZWCtucjdXa2R4VzhjeEdlbzFvUDJSZTN3VkxVMmZBOVdsMVRX?=
 =?utf-8?B?Wm5DMkJ0Z3dFU0EvcE9rWVBKVkU5dG9CbGVCWjBHaTlOd0VzTWRta1ErM1k3?=
 =?utf-8?B?THRDV3pOdkFOUlJRQzhoaGIyT01JSlZZamk5NVk3aDBCT0l2V29WcVRBdytP?=
 =?utf-8?B?dk9BYTJNQitSc2lheDRNVDRwU3FObHFxaWFLSFlSSkkrNHhTaEs3TDF1aUNP?=
 =?utf-8?B?ZVNyVHhHNHN0TTZ5OStYVzNxTWJDV0xHeWdZZVNocElPVDVvK3l5a2w4cUxM?=
 =?utf-8?B?NUVxVXB0WGExLzhlMlJuRUwwV0k2dStUT3lBVnFEbldrd3dTbWVvVy9TNDM5?=
 =?utf-8?B?aGd1NTZRNENqUHNUS1Z0VlRvbHZDUnhYNmtTWXR2UkVEcDRxUm5UTUNXZjVp?=
 =?utf-8?B?ZFhvVmZaQXRtc0w3dnVGZzVrZ3BaMHVSSGlpOVdPcDdkRnBuMlQvQlFZUzlQ?=
 =?utf-8?B?ZUNoSFdZL1lheVpydEQrQy8wbjJ4YkdBQzlkdzdYYytnbmVxTWxFdUlaczVN?=
 =?utf-8?B?OC9vM1RCM2x6c3JvTU1WYW9oOEVQUm00bGdiakl0VGNITGtmTE1Ob3JRYWdD?=
 =?utf-8?B?WUk2bkRJU0E3SUs0M3MxMmR5UmxncTZQWTNHTXlBYzFXcUNKNEZRcnFqdTNq?=
 =?utf-8?Q?v4v6w8SMexKhOByGVDf05ipjrHm3GR8p78VgV?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15fd5d5c-0469-473c-a273-08df4e84feec
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB10021.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:55:23.0718
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jOVIXefUN5cTDXOmqeBCLrNPOtzhEesmhH82SNHaePw3hFezJboTY8Hz65TAh9x3q+3EjK1+vr43+81XJ4p7sgAljoCNetArbcxIqgJWZSxjYzOG4nv8K90OJoIbVq+W
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11540
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chancel Liu <chancel.liu@nxp.com>

Disable runtime PM if the ASoC component registration fails to keep the
probe error path balanced.

Signed-off-by: Chancel Liu <chancel.liu@nxp.com>
---
 sound/soc/fsl/fsl_mqs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/sound/soc/fsl/fsl_mqs.c b/sound/soc/fsl/fsl_mqs.c
index ce12cc79b9c4..b171120952aa 100644
--- a/sound/soc/fsl/fsl_mqs.c
+++ b/sound/soc/fsl/fsl_mqs.c
@@ -312,9 +312,14 @@ static int fsl_mqs_probe(struct platform_device *pdev)
 	ret = devm_snd_soc_register_component(&pdev->dev, &soc_codec_fsl_mqs,
 			&fsl_mqs_dai, 1);
 	if (ret)
-		return ret;
+		goto err_pm_disable;
 
 	return 0;
+
+err_pm_disable:
+	pm_runtime_disable(&pdev->dev);
+
+	return ret;
 }
 
 static void fsl_mqs_remove(struct platform_device *pdev)

-- 
2.50.1


