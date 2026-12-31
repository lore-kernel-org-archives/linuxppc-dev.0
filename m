Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A9E606A684
	for <linuxppc-dev@archiver.kernel.org>; Thu, 31 Dec 2026 01:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=P1TSx7Ee
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k099W2mjzz2ygJ;
	Thu, 31 Dec 2026 12:59:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c202::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798682367;
	cv=pass; b=Oe/MJRWqMQdpVriYrUCQvYwWDmabulwJqjSypY1iho8VHqSnQhWe2129dF5PnvzrqwD2CSwWsUGItZckKjILWDFJao+Jgg8ZoziXrHqrlNIR6MIUYw+chcLxn4L6OtNpRgzXmUsuIlCK3989HDehXawU96dbuXwlR8BUFklRHtmyhbeNC4D/5vv5iEsztkRC6SedsUoU/Cv6WdzYJthWLR+j0Q5BvqJLFRNSftAlHLzH664aUJ4XFBSLv2m7qmfLstvCVCollGthR42Ph4P9av3m3LsLmhHMk79EmoAvKg7pex0rLlCbmUaJiCtOUiFjWWSwxrb98b3YRbvAcPg6ug==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798682367; c=relaxed/relaxed;
	bh=HKt8mnO8POnsRlwgywKkuLVQ1jX4Pyg23Q890QfIamg=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=P0ve694vbp+hMT5W0Px739dPRqAbIcAJChtygcUMHukXonfgGInzV+G6wspSNrQ9G2uiTk3VjaaWT2+N1meS+HeStRIOjQdXw6oZ0ArUB0zAFNWYfB+Ut/NeP8SMp/EAF3AbDBd3hRL3ryeouRdQtZHyRpkfNRipOFgmsPBaEPrVTduMWKO1QZUkEViY2VwThXTzeCH3f8Z1UjPaJ5w7XZ5XgKUGppfEjUxeHHqDtmUT4+PkJ3AZIgVO151VpGruOt/6JyLVuDSITopA/wjUGD0v21IhzdGZDtTukFMAvzg/S8YEIjm+v9jkL3lItv1Ufe7B/6EG/pgqo5LP1Y5ENQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com; dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=P1TSx7Ee; dkim-atps=neutral; spf=permerror (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@nxp.com; receiver=lists.ozlabs.org) smtp.mailfrom=nxp.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=P1TSx7Ee;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=permerror (SPF Permanent Error: Void lookup limit of 2 exceeded) smtp.mailfrom=nxp.com (client-ip=2a01:111:f403:c202::7; helo=gvxpr05cu001.outbound.protection.outlook.com; envelope-from=wei.fang@nxp.com; receiver=lists.ozlabs.org)
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazlp170130007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c202::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k099T57g2z2yST
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 12:59:24 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g4QCeulmfZcqeJ9qVNeRtPWIyelwHXbyWxLnMTqCiu0+IgRIbsjxFTywIub0E5R/BwM4IPui37q/8DjtKv9RHJ39sCSIIb9ovHZTeAQWRZ4nB/AhpkQSZqDyH2sOLG88kDeSZqmqG1CrJQplQia9LvMWZzRZOibAuXVlWr4aPnTNpS+HViXRE7zQAAC8zJDibVu2MeciLRCprNK0quf1a33zgtbXemqcJpWyDWLFbjY+4XQWsHLQxWeIoBFUoBxsiMrB/uqm6v7Z4IlW4tpfAF/he0x0OX0ELJNePs9mDV/qeW/nWqzjs/xOsWNziE+QKP+Dt7JjetvM7qOE1IdFeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HKt8mnO8POnsRlwgywKkuLVQ1jX4Pyg23Q890QfIamg=;
 b=LKIF9OELYxbnIGTLkehWSlOjqUUHoA+UQroRMN7jFxoUGOjI7Y/SKRxGoFC+yl5O4G7OSO5d/vPfpo0ZEB/gsgtK7RxMPya4ZyxUPRJgbipYwE8RSGDfUiYT9HcL1U6GfMHOcUp/TjcJZ+ZLWMf9EfGq7gOtZ36zTQFdhLPMc5bBZuK6WWGsKoQosnkHEIwGjWB7CyHmEKCobBllN9iGoHRsQgvzFoZvrqF5psk2WAE5lRw1KX2dgQJwPuA48mMAHZdkZjl7XrFFId2Wz2NL03yvJuMogiUBBp85LDBrUcbQZbKOtywLQuIhofsD6RNEblkYnOxKYVKHLkSCFLCeiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HKt8mnO8POnsRlwgywKkuLVQ1jX4Pyg23Q890QfIamg=;
 b=P1TSx7EeHPjG0guHuvBDk/eKjOh9497w+FmsAHnUtbDgv2tNxYY9xhKVroPHCgSjF5xvMDAd6KAui/gxCVU6N2ywbb4lFOlwcdOvo/5tfF/xb7ybng/7eTZ6+jmokbzO3hnCOEomW9amnHwIe2cR5ljUzRNphpkGfUGUa5W2rtNsCBOhWuzVdjwRK6pa9uit1GBNyCKTOqFO0dwjdustxgkT8EQpeipEkHSjgVYJQ+yI84kwyuTP1D4oJ8YbrzcnCECBghG4uMEN1hS4FLCEF5upK1QDpVEDeJmAHGEipZt29wjoMVE+8tX2PPSSYnVexxJyZVs4Sc+tvEhfE9zEeA==
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com (2603:10a6:20b:4e6::17)
 by AS8PR04MB8610.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 01:59:05 +0000
Received: from AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680]) by AS4PR04MB9338.eurprd04.prod.outlook.com
 ([fe80::7c4c:9c56:8552:f680%5]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 01:59:05 +0000
From: Wei Fang <wei.fang@nxp.com>
To: Marek Vasut <marex@nabladev.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "David S. Miller"
	<davem@davemloft.net>, Andrew Lunn <andrew@lunn.ch>, Clark Wang
	<xiaoning.wang@nxp.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, Conor
 Dooley <conor+dt@kernel.org>, Eric Dumazet <edumazet@kernel.org>, Frank Li
	<frank.li@nxp.com>, Jakub Kicinski <kuba@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, "UNGLinuxDriver@microchip.com"
	<UNGLinuxDriver@microchip.com>, Vladimir Oltean <olteanv@gmail.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linuxppc-dev@lists.ozlabs.org"
	<linuxppc-dev@lists.ozlabs.org>
Subject: RE: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
Thread-Topic: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional
 MDIO clock
Thread-Index: AQHdmG4TrjB1wFBZckyU9ExRlmFzRLd2YS5g
Date: Thu, 31 Dec 2026 01:59:05 +0000
Message-ID:
 <AS4PR04MB93384A0C5F99B7495CD6A80B882FA@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261230145707.213850-1-marex@nabladev.com>
In-Reply-To: <20261230145707.213850-1-marex@nabladev.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: AS4PR04MB9338:EE_|AS8PR04MB8610:EE_
x-ms-publictraffictype: Email
client-request-id: fa96cfc2-10ca-4c9a-b86e-d606603d2d87
request-id: 00e8ad3c-b11f-4ddd-b4f3-08df66e1a661
x-ms-office365-filtering-correlation-id: 00e8ad3c-b11f-4ddd-b4f3-08df66e1a661
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|23010399003|366016|7416014|19092799006|1800799024|11063799006|56012099006|38070700021|18002099003|22082099003|261022075727099003|261009223027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 dzr/StPQpbQGfbeMzAk72flGI1K1zGjvJGASoUcwN2ZJyNvXWZOxcpQAA0cNQNJUDHt6dx2Wa/t5VsLwW1ABDBEiYW97jYcMlUoDGCGQu8bfHJMrVxkT6ELXIsGpICXzAbbkrz0KK4p9WG6NujBHB7nnIOEsITwEUe2irbAHdkvWAD8F/3LUF1fcFvHu3VPmTY2PktDHXsZQlwGLGlU+D3gO30DIO+qx3ePobT7tR9D+2Af0PBZ3OGdrfPsQGr6lWjH+04cVUBMY3sM9XNHjJ3ZR3X8DuElySIe8sqzU/eD/CDcK5HTIWFSDdWCgvBaFejTwN8R7MSJD8xXzxUiQMrF0qEezG0fXKNtKx5OTLh+walE+ocQ+G+amz8FQ2LhE09jCkd4nsmW6Mi+ruRF3Y0jw9c4lhIpWFtMSAKvhtOMIvqpqbaQfQnsWYvwPazbpYXKx6I1sJ5gpVyRRgfU/8QU7DtZZ7Ir0/5LaKzhw/rnET5KHsP6SQhjii3/Oh6AoeKXZDWU2DQSw2e+s5e5safI5YvGRfdn0VPu+UpzZodCspkH0Zg9RSeETpnRGFi/N9OUOMQu8Ns2hUfnpOI66N/ba8yl8Okyo3ffRTIQzqz0G/pqz1BIkE6x63PhibpNOWyz/K7s9PfY407ZIxbO7ZvSwXx/KvuZdRe88GZrECAefSbsZI7XHqQWAeB5GZ1urrg4cSGTrtBNUtcZFm7qIQ7h2K9X8rI5faJsMMS5LLDw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(7416014)(19092799006)(1800799024)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003)(261022075727099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?J9zo25S6a2Le3FXPJJFzojwdObjHJMD21zmNU/mFWM4A3fJCF8LQChi1989z?=
 =?us-ascii?Q?zi411B17Zh3/7jGx1WD0r1xSEil3YcIxWlE0lmvOp/pDqRq0p+m7KEkXTz0D?=
 =?us-ascii?Q?+1t1yohWjV5o7GDlqkvPXJJ0VHDKvF0TJtITZ4MkzUUQ3yskFasp4ry9JjbF?=
 =?us-ascii?Q?6CdRVKHE1Wjcl6tl5CfDi0n3dQ4DPc5v8LjHfQyLA9j5ttAAJaCAzSJ6I+76?=
 =?us-ascii?Q?rZWsdL2P8PFsGtc3zLuCqhsVe9B+hgZm35/LiY4RObUd4pkfN7nz98NKz+X/?=
 =?us-ascii?Q?Q9bTzmpnHJuEXUCM+U8OuBRJ5G25Bd6vjhVnR1NN9mRVqUazh6n4YIFoJe/G?=
 =?us-ascii?Q?KNoUQRB5jH3Ux6RoPoM6h6/G0AYaHKPnbrZlajmVy3DQXxrKmg63VEm9yCZm?=
 =?us-ascii?Q?Wm0ZekLJHhzO2cArSjlWiZf3FHsTBpQhQQ3xaVE+WSd/RD5IAsbQlKz7tlkH?=
 =?us-ascii?Q?hJH2o2xBoA5y2k6T9LKJWN05i8KFuGS9WZ5kw3wWWsex1AM3st6wDrJVpa3W?=
 =?us-ascii?Q?YlThQUdbTsyGEfYg9LeZRkD+u51cEdcFq8P+YLQC1QPDD3r6MPlMob+gBeZK?=
 =?us-ascii?Q?6I06OkVIl1NUVAhY+V64+xM+XgiEZ1iQSobzIaWZmvYQNQGJGTcmqr8G07Aq?=
 =?us-ascii?Q?R7JzduR3V6nAtC01k86Z5a4XnqHEyIXDqVcHpVz5WdJxb8IKGOa16tyKS4YX?=
 =?us-ascii?Q?bY7qi1vSpr5Q6FhQvYA9qtQIJ3KUTcgpBIguhKsx6uUknppFcEiLHg66iRwk?=
 =?us-ascii?Q?ieOM2epe+LLjbwcTatKuKwJRYZ0RykK2IAg/ZpXiHVw3b6q8D0AaE0uy5LHE?=
 =?us-ascii?Q?c0cPcvAxT2IMF+CCEEFdIh6KFeb3DyXcajneJETNk9L1gZMohJV5YM64+/C3?=
 =?us-ascii?Q?yDB1QjI9DjoKmo3XMUCdSqoNGXT/gh8libMbGdN1HzT+jPU7bcrTFk3ynvSV?=
 =?us-ascii?Q?6b75dHMJ+clMQAzrpbb8bnAEHFdPGxO4E0gT7pLxtuX/FuH91G8PgHSgtnvr?=
 =?us-ascii?Q?7qGnUSpS5mLlZEMoZhuE0Ypn1A27IIZ3Mbwn71RqZ9q7FI+iZoDYaDSa9Aw0?=
 =?us-ascii?Q?Ey4+K3rrrvYJafmFNVH/1QrYwDqpYiBRBTlePMbNdOUCkOV7EUPIitC5S8W+?=
 =?us-ascii?Q?OiLBMToBM24T03LWTpwJYezQIKO2V69mB5an6R3KKyk7bETHQUXaLHpmMvu/?=
 =?us-ascii?Q?cYoMwcvHpHiEqMIckpF4NL/U3oY0gIJ6LPi46L5rUnr3oCu/L5y7vsgT8sJw?=
 =?us-ascii?Q?gAim5cHCk356R6+5UNo+mOB/YjZGdSR9UfBooLEjEUsIBv9E0ZW33tkyxXgZ?=
 =?us-ascii?Q?gcpPnPFgU5GxSMUwDNJ+OZmAfsqUui46sAbBM22gN8wowR5g7l0JkxXL3Q7N?=
 =?us-ascii?Q?oITQ2gGbEso0D3TVZZbRK5wDT1hsw7wZNZsE3M3EvYl5eqsEZRrJgVyyV9uZ?=
 =?us-ascii?Q?9ZwRL4LfbKep1d8a9JBojoBisgY/ToFwfTXGa4/HFK3QFdKe8QiOECK/V/gX?=
 =?us-ascii?Q?Zh4rvvq4Bq6QMtbb98byyLh+HhxJ1yFubQ2wg5259MwXj+CYIT3D3446ZOFL?=
 =?us-ascii?Q?4gH45eZMaDs//cvaDf/ZCzESZazAhuzZwu7Ov0shsrDqXMp3pSGnUATmfzHN?=
 =?us-ascii?Q?nrFI0tEXsB5TLW/xsyUeLus4supxKlFKJY2/4EJv/OM/1j3W++cjcoL8/QT5?=
 =?us-ascii?Q?0Un/jD0NVy3L68gPnxbLjiLI94u9XOkxiylBABIqFbUjgUQZ?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 00e8ad3c-b11f-4ddd-b4f3-08df66e1a661
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 01:59:05.4658
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gZngXTcIeUa4BOyVAMZxACRfYx9azlYr00pkRGZNoFob71P/H1u6ymHEtzjixWjjff+v7716+fblCSvfC/bdyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8610
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +  clocks:
> +    items:
> +      - description: MDIO reference clock.
> +
> +  clock-names:
> +    items:
> +      - const: ref

We already have a 'ref' clock name in ethernet-port node. So, the
name is a duplicate. See below
         clocks:
            items:
              - description: MAC transmit/receive reference clock.

          clock-names:
            items:
              - const: ref

I would like to designate this clock as the NETC system clock-which,
in fact, is what it actually is-rather than as an MDIO reference clock,
given that it serves other purposes as well.

I already have some local patches that adds this support; however,
since I have other patches currently under review, I haven't been able
to send them for review yet. If you would like to implement this support
yourself, you are welcome to refer to my patches.

---------------------------------------------------------------------------=
---------------------
--- a/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
@@ -42,6 +42,14 @@ properties:
       - minimum: 1
         maximum: 7

+    clocks:
+      items:
+        - description: NETC system clock
+
+    clock-names:
+      items:
+        - const: sys
+
   ethernet-ports:
     type: object
     patternProperties:
diff --git a/Documentation/devicetree/bindings/net/fsl,enetc-mdio.yaml b/Do=
cumentation/devicetree/bindings/net/fsl,enetc-mdio.yaml
index 71c43ece82954..470327efe7b47 100644
--- a/Documentation/devicetree/bindings/net/fsl,enetc-mdio.yaml
+++ b/Documentation/devicetree/bindings/net/fsl,enetc-mdio.yaml
@@ -31,6 +31,14 @@ properties:
   reg:
     maxItems: 1

+  clocks:
+    items:
+      - description: NETC system clock
+
+  clock-names:
+    items:
+      - const: sys
+
 required:
   - compatible
   - reg
diff --git a/Documentation/devicetree/bindings/net/fsl,enetc.yaml b/Documen=
tation/devicetree/bindings/net/fsl,enetc.yaml
index aac20ab72ace7..ba6e0686668ad 100644
--- a/Documentation/devicetree/bindings/net/fsl,enetc.yaml
+++ b/Documentation/devicetree/bindings/net/fsl,enetc.yaml
@@ -35,10 +35,12 @@ properties:
   clocks:
     items:
       - description: MAC transmit/receive reference clock
+      - description: NETC system clock

   clock-names:
     items:
       - const: ref
+      - const: sys

   mdio:
     $ref: mdio.yaml



