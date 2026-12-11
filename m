Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1111606A6AC
	for <linuxppc-dev@archiver.kernel.org>; Fri, 11 Dec 2026 06:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dNY8DJfG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlzmp2pSZz30VM;
	Fri, 11 Dec 2026 17:14:18 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c201::6" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796969658;
	cv=pass; b=VF8uMMzEkmeUtzYJyDx4dIouoMvpM1XXTniMkvTvIxUbt3Nj4YtfekQHTPUTozI9N166XkCE9M8pxYCsXpVEIHb0t/gHTlO4KETb8zeyHU3mJgJd6sXwGWp3xv+qVK1ws2GEbMQVXCLgibohU2whCOyCqmxX3OFsdwM/gsiGCfo+fyDpCCBYA/DFJoHhU6nMZpAP5cdN+Fty64kZR2tZugonGV0WyqbDAoWGiARtk5+5pHu72RaGlh5/CZVM625jAqqxEXpcjXzafYiscQ4MvU9Eo3ANZ5m3qtqNSM7qAJjyvSkXGSIpJZxXynFEobG/X4fz1XeBci6bjIJn0UxoGg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796969658; c=relaxed/relaxed;
	bh=cIckm+cXLGtOjFYe09Lq3ytxZE1Iu6GCnvSwkdsZqUw=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Es1wzTtCu9BGHLqQf42IPlshh2zToFtQ8t+L+4wqF9xzfiQKo8pYrsNSdX1qGO1nJqe2XTRIWBWUisXv200VuHoDxHT+KLJvI+dzi1+T8/O89VkH5kSZzqnqDeu+dFpy4GDhgizJnlp0G5WAACxZo9Cv5gBBBoSwtysQihE3ixCK24QvhsbNDt1rfXBgB+P9xJzu7tf9/BfLk9K1DbcBziH6gkDqgOXtDng03P7IrjUgGA1JyOwP5kodg/cv0ANsiwkPZSFkt7c/FKBuAVuspt7WAsc0rSBURn/JUR3LH1ajsbxHQVR+TTcmytRKCm80T/n2+E8v/qCocbXW2lvGaQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com; dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dNY8DJfG; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=oss.nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=dNY8DJfG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=oss.nxp.com (client-ip=2a01:111:f403:c201::6; helo=am0pr02cu008.outbound.protection.outlook.com; envelope-from=wei.fang@oss.nxp.com; receiver=lists.ozlabs.org)
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazlp170130006.outbound.protection.outlook.com [IPv6:2a01:111:f403:c201::6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlzmn2K5rz30TQ
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 17:14:17 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BEWEC2eINjoeqLmZ5/oKR5hvWJx+MLhKedmf2jqEatcuf3PEvk/X7Tvgk6x/b4gmgnQARXCZLCWvLwcDyZldFBncnCH7yIctR3sW0xmRSbvVTq8d26F2unD03uGg9doYlvkHTg3sDK30HKGK7a7mqBJEZGTzIebQl70yR39RjDqWZ1Ade7A3CpjTH5nwBUOv85dxHvekOxPSWmE48LlKjbGIy7sthkUm/RiSJ06LsBddKT4z1SP4YBq/DVUh+tlEEsp77L+s84f5oiJxRMZVqj8E+1FT4VhH930Z478F4os3sGJmJayQkDb9A2OoIkoJk8prlP29gC7tDc+OcHmRlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cIckm+cXLGtOjFYe09Lq3ytxZE1Iu6GCnvSwkdsZqUw=;
 b=V+Z83P++2pDuEZanIlYGeLGJMySGAhZDB60II0YV+UqlUmAclPgQ9bgmBdKi8fhhmWviVgNHQ7SdQVbY7kY6qYwPJ4+r0elwJ7QAa8lpZ5JUJYnvvB+9TiayQUInkg2Vgqw37toCw8qEmxSX4dp6+dcU9E8FIx7eDnjLribgYVNT5k+3billeByVCeRLJzPPYL+dXezWFR9b+PaJnfFHYnB2/NhFAhxapMTl4g/UZiV6I3ZVkT/DkSYQ61TreHwwYc1/qm0WlJqPR1TDe2czFNW0lJ1Sk5u/Qm05gz93AITx30Uzuz9OAcA+NsQ8CQPVCSGoo58Ok51ZZHWSlcG/3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cIckm+cXLGtOjFYe09Lq3ytxZE1Iu6GCnvSwkdsZqUw=;
 b=dNY8DJfG/eN4/a9ESMGMQO6y6Hk9Gm1QKfcbdxjzamUefEK8owNuPike6atUioD/OgW9j7wX3RW3+xC2yj1NbZz2aXRW66XVRS+4U7zcSBZ0O0Xu5nW8/HrAnJQWuESBkS0leBpDVZsVkbedYswynRMo9lgVb+YjHtjAuDGzGc/XtBKHp9OJDiEyI5LAfe/DQbHq1XpBGoUL4TmTjtP1QvCqVTK6CRMKnZjP4K1zqVgSidvi5WYsQzIBZV/i+O9frG7nMh1jGyuW0xf9pvpCyNGdU9YL4nV25AW107862qAycFvawlMvZV/XAVx/qCt8NOb7rxkIGmmuCjBb5lOttg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by PA4PR04MB8064.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 06:14:00 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:14:00 +0000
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
Subject: [PATCH v3 net-next 09/14] net: enetc: simplify callers of ntmp_query_entry_by_id()
Date: Fri, 11 Dec 2026 14:18:11 +0800
Message-Id: <20261211061817.597311-10-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211061817.597311-1-wei.fang@oss.nxp.com>
References: <20261211061817.597311-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0019.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::10) To VE1PR04MB7216.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|PA4PR04MB8064:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3aedb3f6-e032-4cd8-8b12-4f2bba2a57af
request-id: 3d3a1809-7227-4f25-0740-08df574df242
X-MS-Office365-Filtering-Correlation-Id: 3d3a1809-7227-4f25-0740-08df574df242
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|7416014|366016|376014|1800799024|56012099006|11063799006|921020|18002099003|22082099003|261022075727099003|260925021911599003|10067099003|261028144727099003|260925022911599003|260925021311599003|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261102130727099003|261009223027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	1M1nkE5zu1SMihYsjjvVky7bQcKIDHLMg8eqDhGyMnnhS9rVfo23w3BmH2C4iNqsGFHF6nC5FWT4dB3NgXxr0SmDPQaLGpmQrBvP/bZ2wtJwxvB966sKgZxayFbtZpQbbjlp7QkLmzUklWifa5KW5AcvyPGc3YZzlyvVwRyJBhRZ4vLhhy3kC26M+p4UQ/w/iL0SV/2t3+exyiiEoIgBxaMkd1XdVBx7Lyc2LY5UuMsLvt+HJwjKss6sxwzeW0axfinVEn1bbVYcghVgvMLbjiTC9kUaLI5TVm8any89yizpMQ98v3qe/FNL2zOMvoPWsSzBtjhJ8N8xyXYjVn+cABkjLxMs7MTS0/wSAMb9ggZD/K/4ep2cpaDrAjfTb77DU7Ouq27xOSbxqP4FyOQjc9PmD3Yz30uDHdYXAfA+mtfCRn5jzYiAUOGfV+AB6cgBDILc1EbKT/Zqe0OBi1Eqgvu2K29BM7u7UIx9AKIsVuMaw2ZMvYrGC0uXYe8A+gdmEkL+KqVofQ+gideROgy7VdXNyNF17Drog2JFD2bH/JeGJZK+/EZe2O2uWj/jQdIvYaB+RyE/YzwAM5Cn/TXNzKoREMGTqni3oFtZpKIX+/sN8Koyt29etrPNpztVPvFt/u/dEpvY6z7rK1CHtPuMZk0/bPyNW+Hmc3UNjMIU1SqigIKrgwUa/3IJCqpQwyqSp39pE7nkEqrypwIcoaZPgw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(7416014)(366016)(376014)(1800799024)(56012099006)(11063799006)(921020)(18002099003)(22082099003)(261022075727099003)(260925021911599003)(10067099003)(261028144727099003)(260925022911599003)(260925021311599003)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261102130727099003)(261009223027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WwPzP+X5yM8aJe8q/rG56XU+yYFnyei4pjyZFR8IJKDd3lIjiKA7QWexS5Ec?=
 =?us-ascii?Q?AIJcIO0NWKZtiK6vtFC3yLbeq7W7Qva77ulkyYEDpGd1i+/4eM1C8QbbFtNs?=
 =?us-ascii?Q?SP+brvIvWyQiZghXYqt9r0k8WHwbcFB+qJhUdkTgGAweTZt706nA+BRlzrdL?=
 =?us-ascii?Q?ZzdcgaQ16Xji+J+UYjXC/YFYzH+TMyGaMB6eRTMFbhpIlfkutIuIuGKLwdXu?=
 =?us-ascii?Q?gvDu8K6iC7pvLa3Fae7caY99o1KZ+DXoEw3ifWpHwfxhnySl2nWzwyS1GVYx?=
 =?us-ascii?Q?TaUnUQJL7yHe3sgRDFaW5jfoWMedOALTdngliCFmY5A3aGwk8QYYNRfCuXig?=
 =?us-ascii?Q?HY41S0iumD3kKrckZIgNxDJlupLppuQa7S65Ure8X5Hjbdr+Z34mlObZ+j9+?=
 =?us-ascii?Q?JkJZQGPAyruz/SqtnL/MKmJmt2ejtaSMCw6fAgy3S9CbkQb/leRLDxgBRMEf?=
 =?us-ascii?Q?OXe/hJSWfdxltYoiMBrhuVJSuBTaqGG/b66sSbpvcKMALKYI5oKDFawIK/u6?=
 =?us-ascii?Q?64XzijG9j/wzDJzlLrjqb2TyNAx1VmWm+Ds8qLTTI2eEKQceYJ6JkgiNZH55?=
 =?us-ascii?Q?RxuZQPviBk0kI1KNoy587+3ZK/579Izcb0j0z6mMkggaGoZkH6sOfKCTWi++?=
 =?us-ascii?Q?bxHcpMs/b4ikBw7Et7aI0vqLs4qUiS7hOZMfSf9C2Kba3WVcWces5XYHtI+z?=
 =?us-ascii?Q?vKpXW2rcOaZdbI/U49CwY+h/+9JAMmNkseS+Ys/QavNCqgD9sSY8cVY78Wey?=
 =?us-ascii?Q?HBg1FIhqUbFOhaXMNoHpGdaQ+2M6nhRh9vjVnXtFojEBHnpGskEirEG8aX0m?=
 =?us-ascii?Q?JNrcjJuqqZYBACs2vT5kWLvhWmcJnXfhFv/8t3it9iEgSwbyXVxvKC43rCqD?=
 =?us-ascii?Q?P9OeJnk74n//jrey4gXtY+k75crqhRaMgBp1/TPppiJyntGl42LO6yqX97DZ?=
 =?us-ascii?Q?hsI9kT9wknqCUts5xRJ3bo+5Cas9WFb9cOz5MdlUEK+MMM9ZA+Y/d7LsYFre?=
 =?us-ascii?Q?ZABgkkk3xg9Fd9D4f7tXlTymlyjuA9lupyBg96YaGluy5KO+8uyPrCXcf6hz?=
 =?us-ascii?Q?a2DgNLpmqZ7kaGoAcUzz3Q1aTuBYOxUQnPekiCLlSdNuQkgTGlAoZQMAHUXB?=
 =?us-ascii?Q?/mDrRIhVFYGjlbUhsEMU/wmwEOZo/1Dw+EjKuJ41PEOWQ/8e+sKUZo1cFrrl?=
 =?us-ascii?Q?JY+MocGVpHHnGK1IWmQpKzVIsFuHa14EmnNQMHduo9FSOQGIwCuodXrkhIpp?=
 =?us-ascii?Q?ujJyEm2XR4VMrQ8HtFv0d7K/FztDFD4GYHMdcs9NIdyiSVRL2ZixArQKxGuX?=
 =?us-ascii?Q?DK3JmVOvanJt9ydV3eiQycdj8gfzSTKsh2mjJUVqi7G5FYskxpbFOSY3bbJk?=
 =?us-ascii?Q?q+7bpBWMxKbG9o+x0gsIxtXun4rCZGXzgZYlI85OkvVa3X+zRqV5kgwWU7va?=
 =?us-ascii?Q?Cfo0oxKrSDQVL2q2VgzDhT7gYkBGtWc2M1Pipa3URLYN916VHtMD+yIam+e8?=
 =?us-ascii?Q?if8KbJmCk4n71VusFJ4ujB9aj+6DFvswY+dLmGZGPISE8WqjKndGWzCvXLKI?=
 =?us-ascii?Q?2U5rOkAM5URaEkUWGWczAZzVRZQ1pauuName7YqF63Sjb9b6UJ3C93PNj90T?=
 =?us-ascii?Q?sMRFoG2/fB0STeZIHyZLxF4I48rD9Xd6Lbxeb+6EO/moqdxvAxahMy/1NQ8e?=
 =?us-ascii?Q?1lMbKzrv8mh3/JqmvFBH2pxrZRROPY5FIyD0tZDOH8BCkYsplRnWx/RAwVpw?=
 =?us-ascii?Q?8DJxXXZMQYNcaxRX0g1qxTgXpQRNh7cXEM1j/kTOi2FGZ2zIw2rk?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d3a1809-7227-4f25-0740-08df574df242
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:13:59.9530
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a70kr/J2aTBPcS9JRwQ2ZqGenjBdpgbpslp0n6DEPLuiLo3PJ8R3BfimoiIqc+ZakuZwadLZ8dIRKHMegsvTPAhP8biU019Owm+9u7Wv1YOe3H2FZ3nCPdGfTndQqbl6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB8064
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

Most NTMP tables can query an entry by its entry ID, and they follow
the same logic. The current ntmp_query_entry_by_id() still leaves the
table ops lookup, buffer allocation, request filling, CBDR locking and
response unpacking to each caller, so every query wrapper duplicates
that boilerplate.

Move this common handling into ntmp_query_entry_by_id() and take the
user, table ID, entry ID and entry data directly, so a caller only
needs a single call. The response entry ID is now read from the first
field of the response buffer, which lets the one-field struct
ntmp_cmn_resp_query be dropped.

Convert the MAFT query path to the reworked helper. More tables will
reuse it later.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c   | 107 ++++++++++--------
 .../ethernet/freescale/enetc/ntmp_private.h   |   4 -
 2 files changed, 57 insertions(+), 54 deletions(-)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index ddb97f6009e51..0f539ce5136b5 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -740,48 +740,82 @@ static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
-static int ntmp_query_entry_by_id(struct netc_cbdr *cbdr, int tbl_id,
-				  struct ntmp_req_by_eid *req,
-				  struct netc_swcbd *swcbd,
+/**
+ * ntmp_query_entry_by_id - query an entry of a table by its entry ID
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the entry ID to query
+ * @entry: used to store the queried entry data
+ * @ua: update actions, some tables support resetting the statistics
+ * after the query, in which case the caller passes the update actions,
+ * otherwise 0
+ * @compare_eid: whether to compare the queried entry ID against the
+ * entry ID returned by the hardware. Only a table whose response data
+ * starts with the entry_id field can set this.
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
+static int ntmp_query_entry_by_id(struct ntmp_user *user, int tbl_id,
+				  u32 entry_id, void *entry, u16 ua,
 				  bool compare_eid)
 {
-	u32 len = NTMP_LEN(sizeof(*req), swcbd->size);
-	struct ntmp_cmn_resp_query *resp;
-	int cmd = NTMP_CMD_QUERY;
+	u32 req_len = sizeof(struct ntmp_req_by_eid);
+	int cmd = ua ? NTMP_CMD_QU : NTMP_CMD_QUERY;
+	u8 version = user->tbl_ver[tbl_id];
+	const struct ntmp_tbl_ops *ops;
+	struct netc_swcbd swcbd;
+	struct netc_cbdr *cbdr;
 	union netc_cbd cbd;
-	u32 entry_id;
+	__le32 *resp_eid;
+	void *buf;
+	u32 len;
 	int err;
 
-	entry_id = le32_to_cpu(req->entry_id);
-	if (le16_to_cpu(req->crd.update_act))
-		cmd = NTMP_CMD_QU;
+	ops = ntmp_table_ops(tbl_id, version);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	swcbd.size = max(req_len, ops->resp_query_len);
+	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
+	if (err)
+		return err;
 
-	/* Request header */
-	ntmp_fill_request_hdr(&cbd, swcbd->dma, len, tbl_id, cmd,
+	len = NTMP_LEN(req_len, ops->resp_query_len);
+	ntmp_fill_crd_eid(buf, version, 0, ua, entry_id);
+	ntmp_fill_request_hdr(&cbd, swcbd.dma, len, tbl_id, cmd,
 			      NTMP_AM_ENTRY_ID);
-	err = netc_xmit_ntmp_cmd(cbdr, &cbd, swcbd);
+
+	ntmp_select_and_lock_cbdr(user, &cbdr);
+	err = netc_xmit_ntmp_cmd(cbdr, &cbd, &swcbd);
 	if (err) {
 		dev_err(cbdr->dev,
 			"Failed to query entry 0x%x of %s, err: %pe\n",
 			entry_id, ntmp_table_name(tbl_id), ERR_PTR(err));
-		return err;
+		goto unlock_cbdr;
 	}
 
 	/* For a few tables, the first field of their response data is not
-	 * entry_id, so directly return success.
+	 * entry_id, so skip the entry ID check.
 	 */
 	if (!compare_eid)
-		return 0;
+		goto unpack_resp_data;
 
-	resp = (struct ntmp_cmn_resp_query *)req;
-	if (unlikely(le32_to_cpu(resp->entry_id) != entry_id)) {
+	resp_eid = buf;
+	if (unlikely(le32_to_cpu(*resp_eid) != entry_id)) {
 		dev_err(cbdr->dev,
 			"%s: query EID 0x%x doesn't match response EID 0x%x\n",
-			ntmp_table_name(tbl_id), entry_id, le32_to_cpu(resp->entry_id));
-		return -EIO;
+			ntmp_table_name(tbl_id), entry_id,
+			le32_to_cpu(*resp_eid));
+		err = -EIO;
+		goto unlock_cbdr;
 	}
 
-	return 0;
+unpack_resp_data:
+	ops->unpack(buf, entry, false);
+unlock_cbdr:
+	ntmp_unlock_cbdr(cbdr);
+
+	return err;
 }
 
 int ntmp_maft_add_entry(struct ntmp_user *user,
@@ -795,35 +829,8 @@ EXPORT_SYMBOL_GPL(ntmp_maft_add_entry);
 int ntmp_maft_query_entry(struct ntmp_user *user,
 			  struct maft_entry_data *entry)
 {
-	u8 version = user->tbl_ver[NTMP_MAFT_ID];
-	const struct ntmp_tbl_ops *ops;
-	struct netc_swcbd swcbd;
-	struct netc_cbdr *cbdr;
-	void *buf;
-	int err;
-
-	ops = ntmp_get_maft_ops(version);
-	if (!ops)
-		return -EOPNOTSUPP;
-
-	swcbd.size = ops->resp_query_len;
-	err = ntmp_alloc_data_mem(user->dev, &swcbd, &buf);
-	if (err)
-		return err;
-
-	ntmp_fill_crd_eid(buf, version, 0, 0, entry->entry_id);
-
-	ntmp_select_and_lock_cbdr(user, &cbdr);
-	err = ntmp_query_entry_by_id(cbdr, NTMP_MAFT_ID, buf, &swcbd, true);
-	if (err)
-		goto unlock_cbdr;
-
-	ops->unpack(buf, entry, false);
-
-unlock_cbdr:
-	ntmp_unlock_cbdr(cbdr);
-
-	return err;
+	return ntmp_query_entry_by_id(user, NTMP_MAFT_ID, entry->entry_id,
+				      (void *)entry, 0, true);
 }
 EXPORT_SYMBOL_GPL(ntmp_maft_query_entry);
 
diff --git a/drivers/net/ethernet/freescale/enetc/ntmp_private.h b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
index c356060a17bb9..3b16429708653 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp_private.h
+++ b/drivers/net/ethernet/freescale/enetc/ntmp_private.h
@@ -69,10 +69,6 @@ struct ntmp_cmn_req_data {
 				 ((a) & NTMP_QUERY_ACT))
 };
 
-struct ntmp_cmn_resp_query {
-	__le32 entry_id;
-};
-
 /* Generic structure for request data by entry ID  */
 struct ntmp_req_by_eid {
 	struct ntmp_cmn_req_data crd;
-- 
2.34.1


