Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44575606A32A
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 02:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AoRlvyCG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd7X56zk1z2y1Y;
	Mon, 30 Nov 2026 13:39:33 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c20f::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796006373;
	cv=pass; b=ZFD100Wu1vTmpQTDpbIv0w+Jdu/ibV59D9gwo9CAe/9T7Mor7slMnOHRFoJ+SLeqAGO04P6je6sl4SK5C6uSRGIIXC9Aq57+0ZIkzdgoJrb765xGgx6kEsqiWPg8l8olXmRqHfx3m5y91p9MTJqWYAsJgwFyVOfisF9/VqVs0BchlJPoSNWom+9vgHZXrsS0Zg1R193v1jmgaA3Hi6RjBDUEB9Kmon8euBA+025Srsup7dZUDN31z0xasYkX3ra/9WgTZn/A5MNM1UkDfywbmvIiqktVhMgpjCUTGaz0MI87PC+lpoxTyL9muhuSDxbR8pf9Mi1lui+XJnJ/aKEO9Q==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796006373; c=relaxed/relaxed;
	bh=up5eAUQBU0eJDsIY2wXlK0zOtuHR3FOKiSdMkylfkFo=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=Wc8R3iNn3k1E7x/kTis46g636jEvEgD7ZQSvpk3D+eoIbafrTCIpuYK8LmOkpMGzi0x5thh7NPuCNsKCVUBYfNOwoCqZVk7UI7QR/TcUZ9gkfMS5IMjI6bF6Gshi3pkFKdba72xLQeNX6PpnAnVK25LbmwPWpbz9RNMCMLsWW9Rnue9IKRn8AgXYPh50GwlF+QY33KVXyaPQfUDuJDpmeuiZX7JUienDlriex3xtpP48U8fu8bt/GUJFRIymsG77dsS3SWpaj91i7pbPNxMtNU1E/93b0NAAJbAjE/9aA2bk9mM99LaUrEOswkjHR/vZ0sCWstL5VZ881RmGrisnkw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AoRlvyCG; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=wei.fang@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=AoRlvyCG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c20f::7; helo=osppr02cu001.outbound.protection.outlook.com; envelope-from=wei.fang@nxp.com; receiver=lists.ozlabs.org)
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c20f::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd7X41NSwz2xRv
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 13:39:32 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wdipP0Fs2eVHQvNtBym7ATVSTrfwLBHUgC2Vh1Z3EEA2/5E7vQwdbTHhBGYdYQzLZhDS07sx6XUSmuj0x8ALlITeOMgr+Iw30IhuWc+nqOdv8yHZ3TJM0ugaJOeCkYycXN8OEs/ucad4bLB2os7ndrTTVm47SM+oC6pN9oZB+jxC8CyqLh5B2npieA/5yqde3hYC7ZV3YoNVZWZINvMC+qLveuqHAMWsPC04DRwKNcQ0D1HMTJreMf4dTs75uyPKuLvom+RUW/oB6fXRrn1xp+QE7TAjUDBn+4PJvIulO0TQotDjZQFoRStT57IBAyNOzKfYsXZVIh6NK/Rpxj/Pnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=up5eAUQBU0eJDsIY2wXlK0zOtuHR3FOKiSdMkylfkFo=;
 b=fQ7KkbmwZAAcOydr3EoldLx0MXZYjD+JxDlh8+FUFctKznWvgrUbmpLJejj+NjZHAsPtmet6D6LuW1s1xOEJ+gxd14K+iciAEUnqOPoP3+BzaImdicg2OJv9EE6deq8ykRMY215aFb/mEieHGYfYr+U69x08lrXcI7M7a88XPup3alH4dQmED8a/vxu3pUGWUlNg1sw+PwueW6FXX6tS3TwyhzMUaWxSxHB+tqpprByrTx+iR57q2ogJyIXh6DU3wvP9meAdY0JChF7QgilbZzEgz1JSKhhly5vn2qTzF5qh6AP1OUNQjVIS5Er6/VcwMoBkOQIDeocYusMTRWWXOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=up5eAUQBU0eJDsIY2wXlK0zOtuHR3FOKiSdMkylfkFo=;
 b=AoRlvyCGOmrG6/UU/VbNYY5tdTM5lrY/DeMkPsE1nLQsoS9NMPnukPVJzz0sud+BpCxisoVKARptewKahwevIKXBzrRmOnAMwGjDIC6Vhsu+yLeit5M3j66akDI6p7aLdrIwSb7Eih9rLIQ3HRAws2OdIxW61bIHTn0CEJ2tnQXZUAY7EVEuidJgMTxeT36d6eJy8nvIQGJq6sO/Y12/drVPDA1o8Ltlh9ZgmRmv+YX6tWPNw/OFNDwJh2v5auIqv0AjiVMDz9H9adSQnRen17NurarAolcvWYv8h24L2cS4BPq8IC9ZAMZiEeq1worh3YByLiQuN4hUn+VT59ZmDg==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by DB9PR04MB8431.eurprd04.prod.outlook.com (2603:10a6:10:24e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 02:39:16 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%7]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 02:39:15 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Paolo Abeni <pabeni@redhat.com>
CC: "imx@lists.linux.dev" <imx@lists.linux.dev>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linuxppc-dev@lists.ozlabs.org"
	<linuxppc-dev@lists.ozlabs.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "Wei Fang (OSS)"
	<wei.fang@oss.nxp.com>, Clark Wang <xiaoning.wang@nxp.com>, "andrew@lunn.ch"
	<andrew@lunn.ch>, "olteanv@gmail.com" <olteanv@gmail.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@google.com" <edumazet@google.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "horms@kernel.org" <horms@kernel.org>,
	"richardcochran@gmail.com" <richardcochran@gmail.com>, "linusw@kernel.org"
	<linusw@kernel.org>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>
Subject: RE: [PATCH v8 net-next 8/9] net: dsa: netc: add PTP two-step
 timestamping support
Thread-Topic: [PATCH v8 net-next 8/9] net: dsa: netc: add PTP two-step
 timestamping support
Thread-Index: AQHdd9JFrual8XbhpkqJwtDHKU1MD7dBzqMAgAQpGNA=
Date: Mon, 30 Nov 2026 02:39:15 +0000
Message-ID:
 <AS4PR04MB9338C9ACFAE21ABE06E8FE06884E2@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261119030534.1892935-1-wei.fang@oss.nxp.com>
 <20261119030534.1892935-9-wei.fang@oss.nxp.com>
 <fa61e083-d6c0-40d2-b25a-f83cad368397@redhat.com>
In-Reply-To: <fa61e083-d6c0-40d2-b25a-f83cad368397@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|DB9PR04MB8431:EE_
x-ms-office365-filtering-correlation-id: ed70fdad-b070-4e3b-520c-08df4e8b2043
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|19092799006|366016|1800799024|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info:
 XBPMgJpGBOq4HiuX/CQK24QGCf1UyCM5FskzrPwZKB8qa2xCsw1g48DjiRTW3+gRuTw5dq1bH5TMqom+q5B0SNN9B3MwiJusGAm6sr3yaS6olyTVHSYLb5NojqXMAUw+Y8MMWvKNjQIBegiYj6ek3CZHlZjIHxMntlp5jc7UOWZDV/BRoiTbxsVF6Cm9oPo4NL4jHrdnYEDfbBtWONM57Kfim7+SCc8mDB9wbY1O9h17rQ5/y0HkGfBdqbK1/Lo6GGXkfM7Lsr7V3kF7WMinC4wdUMalbThgLlVdaZJBOaDKf9fRBL7FkvjRVWeRtk2BzVTDA7+egptmnCuP4cKBGtAeQCW4/OgTbExz8jOk37S+G70kERksYEycChvKMPYxp7uKxD2Fcyet9BFJflWLTVOwyhJufFnMXj3aAqa+Jmdej4YKXdpoXxUYFaHZdiuctTNVA4tEhGYZREKmYfS3td515y5w6tj8ZxNvlAgulQqR5tIFRYIPchf1N+Wh1LAIbuzGip5HRVhl+fJ62pfbvytE0ZkHSjFZBq80X37nqfeC085itpEBe00Pq7xyZMGbJQ6BzDXP9Rya7IxMrfw6QjPisbrCYtxbFAaygVGk7CoWbrGprwZ5k3E8lAcNb0l6vtbGIpIxbyV73F7EnOYlK8aLy+pnDyzouX28fJsthcQZK2vzwbe/AiSiolwPU3QR1Cm9kjVJUhZmc7ZHnFH+5xuaSZipcMG+H4gaMXsnm00=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS4PR04MB9338.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?L1AxMGd0bC83dnlSTFdvM1dNc01pTDgzSHlRMjZlSmVVc3Y1V1ZqZ1ZRU2h4?=
 =?utf-8?B?cElndjJWYnFZb2t4SkV4Y00wWC84TGhBNkJLM3ZHZ0RQd1dDNzAzSHpzTU5i?=
 =?utf-8?B?dmFrSmJCb0xOVzV5YVFlVTlwYXdTYzB1VzlZN0Nkblc5cVpiVTllTEVwbCtJ?=
 =?utf-8?B?TDl5TG8zTzh6dU93dVFQYlArUHFBWHZ3bFg0UENnSkNoT2c3ZS85YnUzU05E?=
 =?utf-8?B?SVZRTlVkeEtsMUhiWHNiT0NKV3ZjVDRPT2FVUkJzSGJoZUszWUtoVEIwQnU5?=
 =?utf-8?B?T1crSy85aE1Idlhwa3FXSy9DKzk3RHJ3dEZadkp1U1kvOFhRcVlQL2hLT0Ir?=
 =?utf-8?B?aDIvV0pFeE5OVy8ranNRYVlxSzBaYkp3a0NzandCVGJ0YVkrckFVMnFBUks4?=
 =?utf-8?B?MWYrQk1NbmtNZlMvbTlzSDZTZWxYbXliYmZGNnV2dGtkaVprZXlJOC84M1F0?=
 =?utf-8?B?SFZ0R1ZJaUM3M08rdXdFV0dIVDFBY0wzRVU3cTY2QVo2T25iZ1BIYWtFWHM1?=
 =?utf-8?B?ZEZGSFd1S0NYUjkzVisvSTdjQU5zekhLdW9PVXpEUktwdnc0OWdXVWtabDZT?=
 =?utf-8?B?VVRhRkFRb3N2Tmtha0VTUkN0NTFmSysyblJZVlFZcjhwTWNhWEt1cmxRbHBJ?=
 =?utf-8?B?TCt0Z201NThuQlRaa3lhNC8xaWdhS3phRCtoNjhtREJKdHQwRk5Md0J4ZnJx?=
 =?utf-8?B?ZUJkYTBpTFFZRzFFYytPbWM1a2FUcDFPRWVNVW45aUp0ako5VzFtWlIwQ1Fu?=
 =?utf-8?B?dnIwM01lU2hwQVJlODRBdkIwR2JyTWdaTHQ4TjRON29UVjVJMVIxa0VQeXVQ?=
 =?utf-8?B?ZG5XanBjTFJHYVlndUI5N2NlR3puZExkSnV6M0FjdVlITVlxWGNLSnNJc05V?=
 =?utf-8?B?Mmo3MGdNRGQxVHBXdWlrcDFPZGdlS2JFNzE0QzFCVk9uKzJtb0I5czFoUDA1?=
 =?utf-8?B?QkpCRnAvenE2NXVvb05WUjFZMjR6cFMxajVXSFl0aXNaQ2lxSkZ4UXJFRWRj?=
 =?utf-8?B?c1dUTDk3WHNhOHduRy9jMG1qNFVtdDR1TEdOM0d1bEdpZ0Rjb252MzBOZDdX?=
 =?utf-8?B?bmJWYm9Cai9SOWRGaHhnNnZsTjRXMTNnQ2UyNm9hTmZUN3RFaHpsbU5GdndR?=
 =?utf-8?B?TlVUWFZUVFQyNUE3TkR3c0tXYzhFQ0VFTVdrRXlhcmIveGlIQzBxMEhpTWhZ?=
 =?utf-8?B?SEZ1YWo1TWRvbmQyZWlMa05CQzJWMVFqT2FWdXdmOHZRNUJJNXRvQ1ZwcGxM?=
 =?utf-8?B?Ri93VU9MQW0xRFQ0bHl0YU5INVplcEg4NG92c0dFRFZWNGxSYlJFandPdG1l?=
 =?utf-8?B?KzhlSGd1M3l5RmgwMUNQTGdmTEhaRGpXOWN0YzdSK3MwTFhSdWVtUHJZRnlk?=
 =?utf-8?B?RWF4R01kZnlsYktxL0haUUZINS83NGJ4NkQ5bFExeENGay80VDR0dXcrSzRz?=
 =?utf-8?B?MGl1Q0Z3MlBjYkRobTkwcUViS3NmRCtqMisyS1Z2SC9JUlBSZVhlMzl6Q1lx?=
 =?utf-8?B?QVJES0xkdDBIMFFsZjlxOHp6dmc5QlhNYzM4U0MvODVVSlFBbEpQUUhRMjZK?=
 =?utf-8?B?T3BqdXlEa3ZjSWxkSGdPVHNFL1VVTktOeGFZK2RnWWlyOGs0Z3NwRk9YM2Vz?=
 =?utf-8?B?Zk5UekVrcVFReTIwVmw3Q2tLMFhiZlhhbTJ0b1Uwd1NDd0RiTng0NWNZaEhC?=
 =?utf-8?B?V1ZNbks2UGNHbWFTb2p6WWxlUk5jaFk0Z0pqTlZIZVRqZ0hhdS9pVHp6Qy9i?=
 =?utf-8?B?NEZZU2MyVXpzUDRnY3VkbkVIMGdsSTVXWkx3UHZFVnlpSW05aGQzbG9uV3Ru?=
 =?utf-8?B?cU1qR29tWGorRkdGWDFzUzBtV0t6WHRYSm5oV3gzR1YzQ21VNVNUOWRaYVJl?=
 =?utf-8?B?T1lHR0x2bXR6TXNtRmZMT3ZFWTNybmNOa3BrTTZONXNycDluUE5DTDBvd0Y5?=
 =?utf-8?B?OGxVVW1wRm11RUxEOFJHMkduS2IxWEMxWWtucC9odEc5dm5FTFB6L2ZSOHJN?=
 =?utf-8?B?L1paMi90RTE2QmY0VEJFdVdvMEtsVVQ4M2hicHgvbnlMMUhWOC94cXFTNVVF?=
 =?utf-8?B?RDY2ZFpyOGdaOEszWW1yWi82NlRjOERTQmZ2SWxSZGpHZjh1YXd5VDFkRldG?=
 =?utf-8?B?RHlZaEszb1VZVzQ2eElDQkJPaXpXcTMxUGdVOE9iRTgvMjJIdHgxblMza1JP?=
 =?utf-8?B?RXVScmRvZnMrTTRIYVBLbXMvV2VhMzFWZVRveVRTanhHUEJ3QmZVUlF3VzFJ?=
 =?utf-8?B?cGwxbFBUc0RzZlUza2QzUEYvRlFzY3BoOTU2VDQvUzNtZDlHNStIVU1LTUls?=
 =?utf-8?Q?4zyNkyIpPIXeLMP82X?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS4PR04MB9338.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ed70fdad-b070-4e3b-520c-08df4e8b2043
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 02:39:15.8406
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eBQDU+6ZgJGBf+iZHN4KQ9RpDqPPJf/oiosgdvVFksRN+bv5CbNGo+Xonb7sXJZNGneVSdI+/y6AXM9fxh4Ycg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8431
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBPbiAxMS8xOS8yNiAwNDowNSwgd2VpLmZhbmdAb3NzLm54cC5jb20gd3JvdGU6DQo+ID4gK3N0
YXRpYyB2b2lkIG5ldGNfcG9ydF90c3RhbXBfdGltZW91dF93b3JrKHN0cnVjdCB3b3JrX3N0cnVj
dCAqd29yaykNCj4gPiArew0KPiA+ICsJc3RydWN0IG5ldGNfcG9ydCAqbnAgPSBjb250YWluZXJf
b2Yod29yaywgc3RydWN0IG5ldGNfcG9ydCwNCj4gPiArCQkJCQkgICAgdHN0YW1wX3RpbWVvdXRf
d29yay53b3JrKTsNCj4gPiArCXN0cnVjdCBza19idWZmX2hlYWQgZnJlZV9saXN0Ow0KPiA+ICsJ
c3RydWN0IHNrX2J1ZmYgKnNrYiwgKnNrYl90bXA7DQo+ID4gKw0KPiA+ICsJX19za2JfcXVldWVf
aGVhZF9pbml0KCZmcmVlX2xpc3QpOw0KPiA+ICsNCj4gPiArCXNwaW5fbG9ja19iaCgmbnAtPnRz
dGFtcF9sb2NrKTsNCj4gPiArCXNrYl9xdWV1ZV93YWxrX3NhZmUoJm5wLT50c3RhbXBfcXVldWUs
IHNrYiwgc2tiX3RtcCkgew0KPiA+ICsJCWlmICh0aW1lX2lzX2FmdGVyX2ppZmZpZXM2NChORVRD
X1NLQl9DQihza2IpLT5wdHBfdHhfdGltZSArDQo+ID4gKwkJCQkJICAgIE5FVENfVFNUQU1QX1RJ
TUVPVVQpKQ0KPiA+ICsJCQljb250aW51ZTsNCj4gDQo+IE5vdCBhIGJsb2NrZXIsIGJ1dCBJIHRo
aW5rIHRoYXQgc3RhcnRpbmcgZnJvbSB0aGUgdGFpbCB3b3VsZCBiZSBiZXR0ZXI6DQo+IHRoZSBs
b29wIGNhbiBiZSBzdG9wIGFzIHNvb24gYXMgbm9uIGV4cGlyZWQgc2tiIGlzIHNlZW4uDQo+IA0K
PiBJbiB0aGUgaG9wZWZ1bGx5IGNvbW1vbiBzY2VuYXJpbyBvZiBubyB0aW1lb3V0cywgdGhlIHdv
cmtlciB3aWxsIHBlZWsNCj4gYSBzaW5nbGUgc2tiLCBpbnN0ZWFkIG9mIHRyYXZlcnNpbmcgYSBw
b3NzaWJseSBsb25nIGxpc3QuDQo+IA0KPiBDYW4gYmUgYSBmb2xsb3ctdXAuDQoNClRoYW5rcywg
SSB3aWxsIHByZXBhcmUgYSBzZXBhcmF0ZSBwYXRjaCB0byBpbXByb3ZlIHRoZSBsb2dpYy4NCg0K

