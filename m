Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1FC606A327
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=IQXcOjdb
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp5pr09L1z3c1L;
	Tue, 15 Dec 2026 03:53:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20f::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797267203;
	cv=pass; b=G0FQ5uhkBRIPiuKuQaXgCxpRTI2ipiBLCfeK4mttTW/I/NYjpa1tKcwE/WeTiYotfk1NlQAr8vH1OVW9diSxt62vngrtVKDv6Cl0Gclj7K+C+BEoUn1x1PS2/LETsSCRb4wkT6ULEbNOdgm5tVTi56hJ+aQBQpLVtjLH3x2prVBrX1IQLXUr5ERHvXSD7idMq6hcf3Onya86BFDu1bhTkoo0VPZOHHB/StSfFMzDPOsSn6KjVS3RKHAUnaWPYurhRIt5ZX16ePVoLgYrbdV6VDIujYyxTZF+dcHcoxVX/MGcIu+FdpdL2LO7RCNnjiqcLLeLZ/Mao53xoiYpIdQ8qA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797267203; c=relaxed/relaxed;
	bh=V8pge2EbE+gcmG/SV5yaUOai9nGybc/WFhNCVQ2TC9s=;
	h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
	 Content-Type:MIME-Version; b=Pcnh11gamRMkjsjW+L5hwMWaSq4MXjnGbnEgOZw0Is7TvcDsZ9IY2qMaGzq4hQZ/XG3a2rKVIK8b+g5Q4LXcHUcYIiZui91ncFnwiR/hBt72h2eJXE2pRnnCFtn2OnCg54plNZUds5HWDTLZS7b88engdthXs0XpkHpa20kNsPw7BJLI8rkfwewMRCq1Zf9clXK6BmDs4Y40OOFGgjNjkaI0zUSmysOXVcHCnIMD7J3E35QITfyXoDtimqSmOG1w6zF8SbGZVPEVYgUH6rTaxU749HW75Sexm1PbrHVbcSTQ1DDv/87AdVsJQki2ipUYKHsrUVZP0VmxBSjAapmFVA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=IQXcOjdb; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=IQXcOjdb;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=ioana.ciornei@nxp.com; receiver=lists.ozlabs.org)
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20f::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp5pq1Mk7z3blr
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 03:53:22 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uktSSzZl1yjA8BSOQxo+a1pNwfgfXc80Inr2Ex71swnliyMwm1zPfIa2RZawSmWU2EPzfIIfbT4+Ex5VxaSkiJXlo6sye+V4PDCeHvB3hVIk/kyvO0XHiXwHr9WBZ1edjEvyEDm3Dr0uOeKaV32dKKVQitHpJTNDaunPzegfvwXyO6u2azPR0gVpy2dnI+1kzTgvWeTIUd3eE1k80cknPaXWfb54n5HfaR/EE5fmLtDs7p1YMM9ZNxyyDQPPQaAcl4M4lCvX9MJWJHzve0wUGrZqJKcpndMRlCHV6TQknBC9LzuYVCpN/i64QwvE0qaaKq0+nAJYzckmeIFo+NipEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V8pge2EbE+gcmG/SV5yaUOai9nGybc/WFhNCVQ2TC9s=;
 b=luHLrgYtXV9nc3IlNNEttzZO9zF162kNno30zdXcJswX0pzY8Oo+pgCh7YPEozsyLgYeC4EyJB8gavwY3eL4CdTC4FfDwngKIc/+K1S0jWOab8zwYAhqUHMASwm9E8mNgTM5x47lTdfl8mFWsqIqc804ZCf0NZX55jaxr6gSB/SENkJaLY8TyJFhNw7OWJNCBPI24CfndSZSxzHadlsjvH7aCWXK+9KejkTBvnebECFZeq+Mxjz9wZqESbzGjHxiQJyBIrRL5XR/INgMngvxAdmm7PynjzbTBGrav5NvhpRDrQGemmvLeHIYhJ/g7+qLTfhJh2ywHMHPFIat93yKcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V8pge2EbE+gcmG/SV5yaUOai9nGybc/WFhNCVQ2TC9s=;
 b=IQXcOjdbwIOJ/UO4TuSpLSFu+nG82JyBnm6Q3yqQvEGqnbXYDUtArYTfKSLkpwz0x0M4CQ//QW3C1SLgPUvChXEFlCBuLgOzU1TkCtXsf/QyDN4a0FXT3YmOSgXJ7yXwaeg1BkEqAAeoUoAls7tuxrlUGuxDl9AZyS42siaWzFeGLWRPAkFRW2oQNrkyUv7eQKp/ZXmNUb0qCnw91UWl0joELWJ0PnaPT8sXNpNFfgczRXuwbCRY4/6LtAhQkACUCyFbcrsRzgqXsJopjSJ9O4MXpopEMjJSAhBq3grf/FTpEWxZ722KpEZMoEIETt58eP1CZlGfkQCRiyei1aWosg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17) by DB9PR04MB8091.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 16:53:00 +0000
Received: from MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8]) by MI9PR04MB019273.eurprd04.prod.outlook.com
 ([fe80::263c:943a:dcb0:29d8%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 16:53:00 +0000
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: chleroy@kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH net 1/3] dpaa2-switch: initialize the status variable with zero
Date: Mon, 14 Dec 2026 18:52:44 +0200
Message-Id: <20261214165246.4117056-2-ioana.ciornei@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
References: <20261214165246.4117056-1-ioana.ciornei@nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM9P193CA0013.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:20b:21e::18) To MI9PR04MB019273.eurprd04.prod.outlook.com
 (2603:10a6:290:d3::17)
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
X-MS-TrafficTypeDiagnostic: MI9PR04MB019273:EE_|DB9PR04MB8091:EE_
X-MS-PublicTrafficType: Email
client-request-id: 494b62a9-0db2-4b84-be3e-c6fb91565778
request-id: 0f68d1cf-b091-4607-c90e-08df5a02b677
X-MS-Office365-Filtering-Correlation-Id: 0f68d1cf-b091-4607-c90e-08df5a02b677
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	GqCECmCTuAOpSnl/chuAbW4IGDJaP3g7gNWSU1f7kmKETl9mbe41Jpu/wnYmDryNSB5ZT2Se2MtWMympPZ5/64T/rr1J4XCjhj64SZN2mnNV47rmDq08TIEh9XXtYs4mYQ63KU3wgkYdrSDGb6LKhtrnA2xKmo46t6YcZFr3tlkyJegrJyEXHjGpwBaLtVCf/w/ZuBuenTEwxInglHxse+iGcbLbccMW/0bTKPDk9w9O+wAA5iq0ZkpQi9xugSLj0YEX/cdWTOXgvwCE+xEwhHKiaD41NsdBeOA+Rt05RC0gsWtj2UiUTPer4OFelMr8nhN0qkCtZgPPmz+dAvnNjmTt/UtfIo2XPkRkVDKIW2o9H0SkMlmDyvSzJxz6Cw+LF5CCFBTttmQx+OdUzqxBuQFCSNCCIR0Q/GuH3QQZ4wcI0kPFapE5cFIrTXcly02OQ2WsqyYWtVOWlw2cuHpqzWg/Gjv6aY1Ztw0WeoANVLInAXqYWLgP8jraZCa9o1SSHSlUhKvBQlMvEVz0KHTvT44dZVPfjzmh+rAn7HpF/zoSG6/e15394fZVMO4t0Tl7fxe3nfgvFnsDHPVQyxcN5wEgTjxGSiR05HQxOPCKZMuqNL4qetW3/m6+qd+L6NAVYD3GjipPe0KO2Okc86eKhOc59Q52gjeOcWeu/ohHWk4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UdERmb+ubzSLA0bffvT1z6b80Opf0EqMs3ljy53bSBFEqMYMFRRd/+vkF/B/?=
 =?us-ascii?Q?HJhEzA74qukU+jQ6huUWoQCeROGw4/bqnEFVEcG6YjK8LaMO6KzqDiUms5cN?=
 =?us-ascii?Q?EbLupzmiTqSkym4nlV9Xfc9CG/EDIbwzyXME1qdqk0spvZToMYCnJb138LG1?=
 =?us-ascii?Q?YceYjk1Of1pN5FaV/MG9FWJz9/hFavx+gH0i/dWeih7HRZ0tZB3sYFDYlFDj?=
 =?us-ascii?Q?C+mttKYWY8IxTxt0Lpxc96LyzGXJ9bQk8Ryk+WLHbaNPEMenSq8/SIJ0Lvka?=
 =?us-ascii?Q?96th3wuqpvdgRELU+1HryXe5O/qTvnZ776Bop5CPLj/a2oyKYABd+V7VM+da?=
 =?us-ascii?Q?bNTjlACN3LCO4k6Md05ES635uxRolTTf1+WQN0cBY7rG8157WrQmxKTa8Kvz?=
 =?us-ascii?Q?H9hiWk3mvuIrVi2vTcut7TusyeL1uPHaHGoNZAkjbYeTkgwRcY9hW0uif5Pc?=
 =?us-ascii?Q?Pp+dEuMOu48bOFfzXXEd+OcNDKPngJAhlSNcp6ph1kmNh0xvFzzAvZsswGLr?=
 =?us-ascii?Q?S3QZM2QgfvfY4HX0XNcfcTm8rZY1NBe7OD1v+KhTNPpwPLoLDwtFReGscNbR?=
 =?us-ascii?Q?16BWibB51FT7seNvwMBIDMLMCZ/6aA4dzsBMpfwvl8qk73eQ0drI3YA7LKJb?=
 =?us-ascii?Q?7s5BeCgaXQxM6k/5JDE6aoMZk2ivKtvWJrQR8W8upLiS9XDFsnz536oURwoe?=
 =?us-ascii?Q?BSguXPYZgajOSBIuihHjGwVH7i0s21ro2rYp2mOUrvc3xA7QvUqdtzbPd4LL?=
 =?us-ascii?Q?oT9cNCE8xO2hLCNMUWIcxUE6k/oD9R/joz9iScnpEMS5Cc67CZN+7jrWB2Yu?=
 =?us-ascii?Q?mgiy8oTyMnid6K3oZRKsnvYZR39SMXQz+UtKExzhbkXHSBg75K+vQBQDxdgM?=
 =?us-ascii?Q?czLoMv0HwB7CXxwZpPUH1utuHekBYm4/Y8SkAUGajDHx9BFFKbjXVm67i/Ns?=
 =?us-ascii?Q?oJ3kzcG/oCOTi8ORAEK3pcIbmrprYXAiMqj/Zsm+JztNZc7QDXKovzBI3MQO?=
 =?us-ascii?Q?/7uRnhX+1xlIhR0ZaTW8tKtVfSB+xjfm6CyMSWbzK4owir4HRQ9J69PC874L?=
 =?us-ascii?Q?D/wf+4N/pDYiDrSEkO1vrDeydD2wVfhbwYHlGMZNYnqzsL0YDvN0CBcCEtE6?=
 =?us-ascii?Q?dePza/6x9b7jytW13FjcAPgIdOvG0T6m8jB7gt8WG06sfvQXJ/CTSfyaJVK/?=
 =?us-ascii?Q?usN8aPR5vcsoaVz8fzYwrf8rLhDapFKVEcBNHrhWU7vHtlPh/4xmnAPJbc6U?=
 =?us-ascii?Q?kwTW7DoFK/MdONdoB+HUxeIVgTjISxfgsmnzQ9fBUw3MoeeXx744Xm3roGYs?=
 =?us-ascii?Q?6bOppe57z03V5vjoPhzPo5qElNnkWX6dtYQVDd5QfyLLdj9wsydZp+SUTzq+?=
 =?us-ascii?Q?eUVMUM05X/08rxNKhZdc6RZzHQMs2g71OfM/0iNm2OrCQSa2WcWBzXQhm+JI?=
 =?us-ascii?Q?/MtllsjDkk/3WGrvgqt069JSpKJpJGuMWBlpvHylNaN3b5tsQRq9FspMi3Wy?=
 =?us-ascii?Q?r7Bma7QKT8HkuKEnq+q83qodUx2PkSZPrubTno1MLZwJ0uCApFNwwCUXLhpG?=
 =?us-ascii?Q?a0y0vrF/1CjkrYMvoB0olBSWCL7hFQ7jdTFina0THKpD63p1gyxJDbg2Y98W?=
 =?us-ascii?Q?Mddg+glSNRRHTMtncfwJGTopodgWetLfJ8JVN38yJUH/cv2wI1NXzqsyi6YP?=
 =?us-ascii?Q?iVKawgHdY1tE4ivsUk4nCoocPahYGjnyBdS+700WwF0lXxA+oGdtO5FvBxhk?=
 =?us-ascii?Q?2J6SrhbvgA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f68d1cf-b091-4607-c90e-08df5a02b677
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB019273.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:53:00.8096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6mWwaoq0t4cpz1kmAbui4mE5matxUwS8QW9j/LLWRJlIHvc9RiIiIQx1HPyypwtcAtQfGmMHceLJoUwLA79w7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8091
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The blamed commit removed the initialization of the status variable
passed to dpsw_get_irq_status() so that no interrupt events are cleared
automatically. However, dpsw_get_irq_status() also uses the value of
status as input and passes it to the MC firmware as part of the
command, which means that uninitialized stack contents now decide which
events get cleared.

Initialize status to zero.

Fixes: f6da276479c6 ("dpaa2-switch: do not clear any interrupts automatically")
Signed-off-by: Ioana Ciornei <ioana.ciornei@nxp.com>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
index fe8ac5e85259..fa7eb34c8397 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-switch.c
@@ -1722,9 +1722,9 @@ static irqreturn_t dpaa2_switch_irq0_handler_thread(int irq_num, void *arg)
 	struct device *dev = (struct device *)arg;
 	struct ethsw_core *ethsw = dev_get_drvdata(dev);
 	struct ethsw_port_priv *port_priv;
+	u32 status = 0;
 	int err, if_id;
 	bool had_mac;
-	u32 status;
 
 	err = dpsw_get_irq_status(ethsw->mc_io, 0, ethsw->dpsw_handle,
 				  DPSW_IRQ_INDEX_IF, &status);
-- 
2.25.1


