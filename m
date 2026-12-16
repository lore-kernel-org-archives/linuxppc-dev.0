Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CD2606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 11:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=SPZfdcEc;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=SPZfdcEc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqBbB63zdz3cdT;
	Wed, 16 Dec 2026 22:32:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c200::5" arc.chain="microsoft.com:checkpointcloudsec.com:microsoft.com"
ARC-Seal: i=4; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797420726;
	cv=pass; b=bQVHcQQTqkfsKGjv1KjFNgDlAO7w+vrxQFZGfT0X24LSIYNRTpagfpvBIPJLlH/jNuMJIQwrqJzV7XcRjpgJPrQHBDm9WPqQgDMqK3cRoUbKqHXLFlZAzO8ouFg75T1/yLY2lMxl30ZwrQ0ui9WhPBC16PjVh9nnPaf61qjdiYySd1svdY67bL9EW4YUZzj/TndvS97wt/HVuobtZP0b9qi3EacQe8mjRH1CTCS8ZYIMmUgxgLyll9Swnb312nAwKF0W0iRJxfY0h3VxhIkXT421TN+v4UrfU7RFXxdHt4cRQrKM4y43sRnPV+hyLxc2EqkC04HuQCHFVKqV1FzrDA==
ARC-Message-Signature: i=4; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797420726; c=relaxed/relaxed;
	bh=f4eblWGDyewH5k+fHuj4qW/V5cSJV9H4T17wBxxd8UE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=QlPWg2OWGEns0MOgUHrXqm72Ez8b4z8pvr36SkgHabwoiydkDNHCejUZpqaXroKaNLtAgqKOh1P3MwgULH/q30AKFfWy5FV08vA1+JyisF+7ymMPro1X7hTHt5lhKBFihalJrSAlL+0FOceteNdkw5tGwb9rRt1Dm/FB33nWnb98HCat/XAUa5BrLzxDUZl/X0ok0g48lc5DsGuKM2S24pjqOUk0VuKyXluzdxvv4djGF8gqNBgGS3wwN3ph30gaFuShtrRB+moyid7Wp6GPztg/5tKM1VdSn98yNoRkY4iIvRfqCuxVL9DWJVPsTemYTPNLFCEpB4ay/gA92pBKqA==
ARC-Authentication-Results: i=4; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com; dkim=pass (2048-bit key; unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=SPZfdcEc; dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=SPZfdcEc; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=josua@solid-run.com; receiver=lists.ozlabs.org) smtp.mailfrom=solid-run.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=solid-run.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=SPZfdcEc;
	dkim=pass (2048-bit key) header.d=solid-run.com header.i=@solid-run.com header.a=rsa-sha256 header.s=selector1 header.b=SPZfdcEc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=solid-run.com (client-ip=2a01:111:f403:c200::5; helo=duzpr83cu001.outbound.protection.outlook.com; envelope-from=josua@solid-run.com; receiver=lists.ozlabs.org)
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazlp170120005.outbound.protection.outlook.com [IPv6:2a01:111:f403:c200::5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqBb84SZfz3cd3
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 22:32:04 +1100 (AEDT)
ARC-Seal: i=3; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=i7Gu3XNcLkbzpeni3anGTYnGrKAJSYqvmFtzSnv01NROGqdD/t7RpGiyBcqS6r1sbvPG3oPIvCtUwUn7DwUCv4ng/O2oX3/F8hMSfNP8hUoiEqP9OmVxWwO1H1Xsv/vEA1gfjKT8ydaGvrDeMY1fOuigraaWl1WitogmXVPmnA/m2pFT0IMPbkbVPB+JLbGaSe4lCDprd0IL7s+N1QfhjQDhsxQTNsOe4I6RZAo7N2T2fBG3pWpVTCu9jxzLZk6563qM/7xA9APvmWL5a6/nKVPZySXQuSIdYEXToCaWoZCdzxsYMRqbXvbYI5xiR0U9aJ4TxFE9+J6z+cO93cRYkA==
ARC-Message-Signature: i=3; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f4eblWGDyewH5k+fHuj4qW/V5cSJV9H4T17wBxxd8UE=;
 b=Mqd+VZDFkhq6jHbi1FXEzZNv+xrfojO+/3tKRR9H0KKo5SB+u2sapcSRU371LC7w2mzl6nFoZvQ9qnnOzew5GiZRy+fIfTryaYVGihp4G88Q0swT2I2yCeTIHqucKBkSlX2fBCMwmaTLtOf55e9EO82vKejIQIhZpzbaOtFo75GKI0omj6lE7bhm9H/oMjvv3hfE3ueJPL4tKDVKxbfQtStnRCjRuyRXqE/pXUSEhHaMGtx+nUbl3hlWE9ipAi8kfBGmVoGdm1rFaUI5r9fWFkG1zhAQjCbuLHhReGtiR0cuwPOBQzwfBdw1N3+URQTrypQKeMqdBuCgAwVJMn3Dzw==
ARC-Authentication-Results: i=3; mx.microsoft.com 1; spf=fail (sender ip is
 52.17.62.50) smtp.rcpttodomain=kernel.org smtp.mailfrom=solid-run.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=solid-run.com; dkim=pass (signature was verified)
 header.d=solid-run.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=solid-run.com] dkim=[1,1,header.d=solid-run.com]
 dmarc=[1,1,header.from=solid-run.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f4eblWGDyewH5k+fHuj4qW/V5cSJV9H4T17wBxxd8UE=;
 b=SPZfdcEcCaTR6HFvB8CJik3hgNbryBXCipM38dUAEiHCquUABTNCIU+9TF1jpHiKIKFsljBGwQbcx4w1pHJrv+J+NXdsap71BWT+Bny+9i9cm0LGR1uQAlddLEi0hNJdZYaa5RjQcSUyOGTMi6QOJHg+12pT79ZTwdALW+GTfcZIsaLl5pg2FHcWpXgif4NA+5qUyb4aahSC8QPuuQBhMPohaJrUYq0RXoMcGW0VZR7cRbKrZKmOIG4KNIYHmuxZGRBYwa1ushJbsHUX4J/qRDr5M27wRurefrpYUMdn6LpR31LslwWOsTZhV+ggN20JqvlGqfXpHf5eYHkzo8loWA==
Received: from PA7P264CA0475.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:3dc::14)
 by VI1PR04MB10003.eurprd04.prod.outlook.com (2603:10a6:800:1e1::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:31:44 +0000
Received: from ZR1PEPF0000E45F.eurprd04.prod.outlook.com
 (2603:10a6:102:3dc:cafe::29) by PA7P264CA0475.outlook.office365.com
 (2603:10a6:102:3dc::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 11:31:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 52.17.62.50) smtp.mailfrom=solid-run.com; dkim=pass (signature was
 verified) header.d=solid-run.com;dmarc=pass action=none
 header.from=solid-run.com;
Received-SPF: Fail (protection.outlook.com: domain of solid-run.com does not
 designate 52.17.62.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=52.17.62.50; helo=eu-dlp.cloud-sec-av.com;
Received: from eu-dlp.cloud-sec-av.com (52.17.62.50) by
 ZR1PEPF0000E45F.mail.protection.outlook.com (10.167.241.55) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 11:31:43 +0000
Received: from emails-5172536-12-mt-prod-cp-eu-2.checkpointcloudsec.com (ip-10-20-6-148.eu-west-1.compute.internal [10.20.6.148])
	by mta-outgoing-dlp-526-mt-prod-cp-eu-2.checkpointcloudsec.com (Postfix) with ESMTPS id 5E7157F290;
	Wed, 16 Dec 2026 11:31:43 +0000 (UTC)
ARC-Seal: i=2; cv=pass; a=rsa-sha256; d=checkpointcloudsec.com;
 s=arcselector01; t=1797420703;
 b=ckgLX/TVComWLPZ2+SBXgfcboDD55/PLoQ3dg0MiMLx2MYwoHLnJhSq01+FcP446zXEmF
 398stC30UOp4BL9TaEiMi9dJXSIIzbCpIRak0CD7WJ/OT7nAhfT8c0uj/eEm9m22wi3D1p2
 XY4QPNh0BIxX11Qbryu9tsz3IVt8l+c=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed;
 d=checkpointcloudsec.com; s=arcselector01; t=1797420703; h=from : to :
 subject : date : message-id : content-type : mime-version;
 bh=f4eblWGDyewH5k+fHuj4qW/V5cSJV9H4T17wBxxd8UE=;
 b=MT2bHf4rOxxWTNPCz7oW+qWLuV/VoWZkNm/AUbfT6pVj5/8hyhT3GiloKjBHd83tu8kU4
 BqAPXihkpBVi9t5fX9fz6oG2nf5noIE9MiZIeKZTpvOewBNto2ea5FwVzS6IFPN2VF19d85
 zDU66Gzq3jU8ghL4wJHaGkTlK3mKcgU=
ARC-Authentication-Results: i=2; mx.checkpointcloudsec.com;
 arc=pass;
 dkim=none header.d=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=solid-run.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f4eblWGDyewH5k+fHuj4qW/V5cSJV9H4T17wBxxd8UE=;
 b=SPZfdcEcCaTR6HFvB8CJik3hgNbryBXCipM38dUAEiHCquUABTNCIU+9TF1jpHiKIKFsljBGwQbcx4w1pHJrv+J+NXdsap71BWT+Bny+9i9cm0LGR1uQAlddLEi0hNJdZYaa5RjQcSUyOGTMi6QOJHg+12pT79ZTwdALW+GTfcZIsaLl5pg2FHcWpXgif4NA+5qUyb4aahSC8QPuuQBhMPohaJrUYq0RXoMcGW0VZR7cRbKrZKmOIG4KNIYHmuxZGRBYwa1ushJbsHUX4J/qRDr5M27wRurefrpYUMdn6LpR31LslwWOsTZhV+ggN20JqvlGqfXpHf5eYHkzo8loWA==
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com (2603:10a6:190:28::8)
 by DU2PR04MB8662.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 11:31:33 +0000
Received: from MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292]) by MMZPR04MB400504.eurprd04.prod.outlook.com
 ([fe80::2f52:2d22:c7b3:4292%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 11:31:33 +0000
From: Josua Mayer <josua@solid-run.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Ioana Ciornei
	<ioana.ciornei@nxp.com>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Haiying Wang
	<haiying.wang@nxp.com>, Stuart Yoder <stuart.yoder@nxp.com>, Roy Pledge
	<Roy.Pledge@nxp.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linuxppc-dev@lists.ozlabs.org"
	<linuxppc-dev@lists.ozlabs.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] soc: fsl: dpio: Unlink the notification context on
 registration failure
Thread-Topic: [PATCH] soc: fsl: dpio: Unlink the notification context on
 registration failure
Thread-Index: AQHdi8AhzAO6wEjfu0ORGzmU5daUv7deTX+AgAAb+QCAASEIgA==
Date: Wed, 16 Dec 2026 11:31:33 +0000
Message-ID: <0bbaf123-5ed0-4a67-8d9a-2134096a070b@solid-run.com>
References: <20261214-dpio-notify-ctx-unlink-v1-1-7290298d033b@solid-run.com>
 <zkwxokeuu7ggjohospgavaq43lprnvcruzwmh5vyf6d2etca3a@xhrulmducwzc>
 <8f0537dd-b1fa-4b91-aa7d-3cbbe32f42ad@kernel.org>
In-Reply-To: <8f0537dd-b1fa-4b91-aa7d-3cbbe32f42ad@kernel.org>
Accept-Language: de-DE, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=solid-run.com;
x-ms-traffictypediagnostic:
	MMZPR04MB400504:EE_|DU2PR04MB8662:EE_|ZR1PEPF0000E45F:EE_|VI1PR04MB10003:EE_
client-request-id: a44eb45d-7577-4584-b5b0-2d79268663ec
request-id: 9ab12905-179b-4bdd-bba1-08df5b68232e
X-MS-Office365-Filtering-Correlation-Id: 6b81dcbb-f4f2-4091-99f1-08df5b682953
x-cloud-sec-av-info: solidrun,office365_emails,sent,inline
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|4143699003|7136999003|261009223027099003|38070700021|22082099003|18002099003|261026121527099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 k86gbczJNO6Wqf/PemBWaduPW49OpH8SJNEsKA2hYMO7Sv2exJfYQ0BMW8TPWXQLRD1gREob+HEnq6oLlAA76l5f3SMvFcMh7DQhlbsgWWCkZE+fEx+KwGN0vG9YV7RKfcg1gJ/ZutCQV1Vg/VxCi6PNKPsesfU88Vb6ukMVeTSJvDVUjAK500bEcJrbfomRwzSpEUddbWvB+X2WlK789QhAi1hySqn67wUvbkUIekaPxaX9IKHBGH/P/USv7E7pqfal+n14zIVkTh0oDp3rQ+NB+I4WMCjwbuQofD6JZsko2LqOEedp/2Ds3ilRWZ7srPHqzFjkeEAXkOrqoIaEChNyslQl/++Sfx2gqLk6yQsyV/LkeBj6+4b4wMRetbO6T3kALPkMmthgH/LT3Srq3FFhql9dr7+v9Xtsskh3eC2NACeXT1vqHYMKKBy+3g9DRjMWdTeOEoK7/RJ1vJw6VMIV1KPivrEz8BCXvehIwvGXxN8Et8vCCVURbugzBOjWSGXzBz0gOLstwYn8mbd2/qFd9LAn0/xLFtN9+yD9OP5BeTmNESstXUEMg907im5WNferKFxL5JWehPpBWf2UrR6fcxkMpTcBUg5MdjPV8vhah04xquSqNS+B+QGDPhLDbz508FZPDYADE3ASQNGI/LEjqBS0jmHY97F5yOYIUA4Fo2OJ65A3tpE6ASvCnlcc2G//DygJLhrVQ9tgVca7IiAZLaRKV69mkhlQOtEo8UI=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(4143699003)(7136999003)(261009223027099003)(38070700021)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
Content-Type: text/plain; charset="utf-8"
Content-ID: <8594093898494D429B4FFB2C1D536ED6@eurprd04.prod.outlook.com>
Content-Transfer-Encoding: base64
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
X-Exchange-RoutingPolicyChecked:
 AEYLhJTSVJosnp98sKY9toyu02rem5EzHev7mEB+jlIl+xFetTJOGeB8p6SnhjO3F/LQfoqOVNg+Awh1z+JFHwX50vjTFrllSv02LpROnoDepQCXssgLyI5hQSjaDZZhyq1juOcKsPIZ/sRRAIuMzoW8jJ4cjJ0YxqkpX8HrD1MVmzsujd+kt5KaZYKi1E1d+dEACcEhXgRm2sWTUN0KxyFk8A6uzbe4MApg1sevtDQki9jdVEF90kpfpHp2Z1kruR5hhvBw1QCa0hiL6iZYwjTr4q9sCmRD8HSDonrDsQS0CVRDPf9Vh8gFpSw+JHz7+jvY91DcFEclDvyoKMn/2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8662
X-CLOUD-SEC-AV-UUID: ade7e3af8f14454895a7f261cf1d5184:solidrun,office365_emails,sent,inline:69ebfb4fdd620a8b3a3d63e619c39298
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dZzon2palEhwb32k9E9CXIbIGl9O0ZLk1kMSutGsXPbuz+CVvu7lDAc/QmGfaD0He2gfTGsgmtOyQheNpBEjxJiOREvFqAvU2czm4C2kLENhr/ptKeuoFOTjf32Pg82dC5HDx1Uhc6lLr/sKSACzWblPJb6gk2tu3Vqx48P8FZB+q4TA5WA2lKzwSWSXg3ad6sS6AEspkbJMBqvpY+UzI1gl7C8juwKO2z/7844pbgmiUC6sQ2Th/6qqz+5m37vGI31VJyuHejPMIqhOWv5bA2dcDHWqpEOpHgUIYgfdllXOssWkuEJLPy5gRZpoX8uReKtQsdcRiSlnLwaudtVHaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f4eblWGDyewH5k+fHuj4qW/V5cSJV9H4T17wBxxd8UE=;
 b=aDkz1e+LZnAhBU5G13bqvSkKEPD88cSfrEL0Y3mOTnN5+GfQ7d/6cMcr8yc46SxRkqii0KvJYqjkh5PHt75nFPeDfZ6x56ylTgNjezcdEr7gGuYeFXHOlIzG+b8P0Is19xYhec5Oh5dbTbmijR6CQj+vPhm+LO6k1pDuvVMkKyLHy4Rkic8WO8S9L33WQn0Rx+txV7AD4vp8WuXnzzUtilkPCDrqw9KrK6sfDsoQ/IpfqMRXDsnGa6CqNwVhgHUiHYJ0EqHM9e+z+Mevaz9YkZmFbLuDasefpKSUDMLm/kpj6gXPJyzU1HZhuAv1Njg83xDJiRthAmXbXKCJ946fPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=solid-run.com; dmarc=pass action=none
 header.from=solid-run.com; dkim=pass header.d=solid-run.com; arc=none
Authentication-Results-Original: mx.checkpointcloudsec.com; arc=pass;
 dkim=none header.d=none
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E45F.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	9ab12905-179b-4bdd-bba1-08df5b68232e
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|35042699022|36860700016|1800799024|376014|14060799003|56012099006|4143699003|261009223027099003|7136999003|18002099003|22082099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GZ6fnetvitQzh/RsPDoENpUvMSTDSFoqAiHDEeTiNX52ZcG2+0mup9vzcoTFhllbQn6hXoWe+mqV9IUKVH9Un1ONiwXpu8nho9UnOAnjUBRfSyxsOoTHnMfSeLWBItGv5J4eMZ8lsaerTE+AlqGpX0MhxNkqyNGWIzIUE/qYKPQFGBz9zvXGaU3PY84QYywsLxlY8hHWanSzLJIVqpUCbZA53Eq2GkEz1qgyOBDqIqXNP0bb+1LT2uctSob30fjbtLG+VFJ3O4Bc0uglRkCn1tL2qq4rthxQoh/qJdIOZzc9/1aPpMuGHISYFuS76oIDAo0AeiGAaREC144Kvrcxd1qhro3dAxqDC8V9YerQd4zsf+SFhJVQinZsu5Yj6Nzh9Lgcixo9TMO2KPRcI3exHUm6vSvnRO3yeJ7TBwd0FYjfcDpGHI8CF/4WA2XnWhvP0kjFUbZFhM7/BL9uLfmGOMReMU7jrMuZYzhCQg1WTB3ayY+eBR9N90X144Hii5AS+v5BxIZSGXHFqdKLct9E5xaEimCtY6nRRBNlBAyGefOD3HdV5e/Y43UlDU00+dMgo+XV0zjf1/lFVRmlIPkOljkYP/Ml1LcMNyz8VY5xO2WPcTsTwkRIRlJZnoGbM+psNZLp6mQKti9T8/QzzPoFIGfQISXp2OkwyPYhr6+5Bu3hpITfzbuIuUjff2edrhmoAQk9ogbuM4BIvAPlxizsDA==
X-Forefront-Antispam-Report:
	CIP:52.17.62.50;CTRY:IE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:eu-dlp.cloud-sec-av.com;PTR:eu-dlp.cloud-sec-av.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(35042699022)(36860700016)(1800799024)(376014)(14060799003)(56012099006)(4143699003)(261009223027099003)(7136999003)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kwsm3wJZQ0I9sTYjYhHMf1iLwoGm+/2mTWlvBePxtHey4X94RlFQpmXnT4ImO4zjwa0ROWCA8QAl0ez9A5FYuqAp59rWvt4MpWAQ1aEFleVP12Jouh+9u0GWdSMM3GfBlV5MdIQcZxMFsVqFtIefWPqMckbHp7L4RMRvQJGlTblh9Pk5V1H6lL3k1wctcBIcCMkx71eXIz80POeMy/zKV0UQRg65NvdkxJoHOPHKA8pfdUP30mc5Vegt8j0bw1Y0etZq//ARVkBBQf8p3gNc0Bqja9f8KcWJ4iV3u028FW58Qx7v9FBZCCDN3gPodUrZgFr3a3a6Uhzuvv1Hj0KxjObSbXmTb/Q2JQEaj8pFZ6dJZwAUZrUkR3zQVd4rd3svgphZWjAlIshrawJJl4cn9DoaHrbwZ+q/gF5C9vhAXmtXT6bppoozurbuVumzs5LD
X-OriginatorOrg: solid-run.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:31:43.6745
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b81dcbb-f4f2-4091-99f1-08df5b682953
X-MS-Exchange-CrossTenant-Id: a4a8aaf3-fd27-4e27-add2-604707ce5b82
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=a4a8aaf3-fd27-4e27-add2-604707ce5b82;Ip=[52.17.62.50];Helo=[eu-dlp.cloud-sec-av.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E45F.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB10003
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQpBbSAxNS4xMi4yNiB1bSAxOToxNyBzY2hyaWViIENocmlzdG9waGUgTGVyb3kgKENTIEdST1VQ
KToNCj4NCj4NCj4gTGUgMTUvMTIvMjAyNiDDoCAxNzozNiwgSW9hbmEgQ2lvcm5laSBhIMOpY3Jp
dMKgOg0KPj4gT24gTW9uLCBEZWMgMTQsIDIwMjYgYXQgMTI6NDE6NTZQTSArMDEwMCwgSm9zdWEg
TWF5ZXIgd3JvdGU6DQo+Pj4gZHBhYTJfaW9fc2VydmljZV9yZWdpc3RlcigpIGFkZHMgdGhlIG5v
dGlmaWNhdGlvbiBjb250ZXh0IHRvIHRoZSBEUElPJ3MNCj4+PiBsaXN0IGJlZm9yZSBlbmFibGlu
ZyBDREFOIGdlbmVyYXRpb24uIElmIGVuYWJsaW5nIGZhaWxzLCB0aGUgZXJyb3IgaXMNCj4+PiBy
ZXR1cm5lZCB3aXRoIHRoZSBjb250ZXh0IHN0aWxsIG9uIHRoZSBsaXN0LiBDYWxsZXJzIHN1Y2gg
YXMNCj4+PiBkcGFhMl9ldGhfc2V0dXBfZHBpbygpIHRoZW4gZnJlZSB0aGUgY2hhbm5lbCB0aGF0
IGVtYmVkcyB0aGUgY29udGV4dCwNCj4+PiBsZWF2aW5nIGEgZGFuZ2xpbmcgbGlzdCBlbnRyeSB0
aGF0IGxhdGVyIGxpc3Qgb3BlcmF0aW9ucyB3cml0ZSB0aHJvdWdoLg0KPj4+DQo+Pj4gUmVtb3Zl
IHRoZSBjb250ZXh0IGZyb20gdGhlIGxpc3Qgd2hlbiBlbmFibGluZyBDREFOIGdlbmVyYXRpb24g
ZmFpbHMuDQo+Pj4NCj4+PiBGaXhlczogNzgwYjYyNjMyM2Q3ICgiYnVzOiBmc2wtbWM6IGRwaW86
IGFkZCB0aGUgRFBBQTIgRFBJTyBzZXJ2aWNlIA0KPj4+IGludGVyZmFjZSIpDQo+Pj4gQXNzaXN0
ZWQtYnk6IExMTQ0KPg0KPiBUaGlzIGlzIG91dGRhdGVkLCBzZWUgY29tbWl0IDFlMDM1Mjk3ZmZk
YSAoImRvY3M6IHJlbW92ZSBBc3Npc3RlZC1ieSANCj4gcmVmZXJlbmNlcyIpDQpJJ2xsIGtlZXAg
aXQgaW4gbWluZCBmb3IgZnV0dXJlIHN1Ym1pc3Npb24hDQo+DQo+IEkgd2lsbCByZW1vdmUgaXQg
d2hpbGUgYXBwbHlpbmcuDQpUaGFua3MhDQo+DQo+Pj4gU2lnbmVkLW9mZi1ieTogSm9zdWEgTWF5
ZXIgPGpvc3VhQHNvbGlkLXJ1bi5jb20+DQo+Pg0KPj4gUmV2aWV3ZWQtYnk6IElvYW5hIENpb3Ju
ZWkgPGlvYW5hLmNpb3JuZWlAbnhwLmNvbT4NCj4+DQo+

