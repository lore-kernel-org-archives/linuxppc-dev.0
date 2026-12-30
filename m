Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB0F606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 15:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=R16ox42s
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jztgf1Zs8z30W9;
	Thu, 31 Dec 2026 02:06:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798643166;
	cv=none; b=n0fzQtHkJ69tIzlJsW6pACRnpR8XYPj3fr4xRx7uKno6kRM+NyxXQBHwY04B71l3NsFVTphqL5nKPB3JTpVKR/xxLCuzfu3R6dBewUsgFegHdYZF3ZkeOfHB0xz8Rurg3uoadJ7p1N+PcZPXkH4id2+shoxKKJxAg+ceEN3IgndqZUKlLdRVZsbWy7CrkWNH09b9qc6VmimsD7HyKP4suB8vOANn7IRrph+W7XsFFnYel/ip6HYlaytPZ/mqQmPsqHPA1A0HildAxhettXjoImAc3b+rh/LjzN97ms4ddxmFX3XVvrra4SwZlY+eSi9WjR3dkAZkCgthtpcpzeKWWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798643166; c=relaxed/relaxed;
	bh=XXb84rH2esPhH9kQZBETf4XOo12qqxUfSXxZxXSqx+c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=UVhBHfOfWLHF0RnZBHAagjUrADf59tc9mVFwxXrZIiHVBOGO/yQeNXq8K4EIMiHdjUxDQ/FikleiCAbIkXesO4t/b50dd4Yl2DddnDYmrYJSam1ORSlynCN2MfuAjMJWPioqMp8oUJsL06McP2bV5B/q5fLzfF+jgb5MToHGOtNQjIfwnFLeBGfMIsY3a4T8tLjOV8xIbD6anERR/+WYvE4p4R7SpDKNQcjpjuDWyZxOVU5WxA6PsnycMXZ/DnK6lRdhUSnxOI+N1hfOVEH7SS3dPQRBlSSuU5OM1IDyyUFGecs55ZCv9s0vR5OxWBhp0Go10xTeTY+6JhBWK0PoEw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com; dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=R16ox42s; dkim-atps=neutral; spf=pass (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org) smtp.mailfrom=nabladev.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=R16ox42s;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nabladev.com (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org)
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jztgZ5Ymmz2yDm
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 02:06:01 +1100 (AEDT)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9CA8D10CCEB;
	Wed, 30 Dec 2026 15:57:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798642641; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=XXb84rH2esPhH9kQZBETf4XOo12qqxUfSXxZxXSqx+c=;
	b=R16ox42szv6jfO69ww1/GBzsljv1cGsuWKg7gplCis6eieCc6a+59LHkjjKphOqQTiTg28
	tSt4zyJ7ZWg9NZHfqLDvt4fnacTDvuqIw04L+8Itt05Q9TrHon2wFdtKb3w6D8BDkzoY4L
	oiUZJBBbgN5nDFLGVUZVD84FLYmAFgMyiLoFSN/jjrikRt1gAuDZhH2/UTbhdVCoeOfFnB
	3UADPbSwpEF28OEZN1nzw4fzxkeQUzIJIa77sPfGN23x5KX1jRKfG9CX/Kn+pYFhnLhTS3
	b3/OAPV9SliFLUh7ytv0wGcLByJLQzNFoK0noph5olbBfaldq8+vkO/67pwNSw==
From: Marek Vasut <marex@nabladev.com>
To: netdev@vger.kernel.org
Cc: Marek Vasut <marex@nabladev.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew@lunn.ch>,
	Clark Wang <xiaoning.wang@nxp.com>,
	Claudiu Manoil <claudiu.manoil@nxp.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	UNGLinuxDriver@microchip.com,
	Vladimir Oltean <olteanv@gmail.com>,
	Wei Fang <wei.fang@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [net-next,PATCH v2 2/3] dt-bindings: net: enetc: Document optional MDIO clock frequency property
Date: Wed, 30 Dec 2026 15:57:00 +0100
Message-ID: <20261230145707.213850-2-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230145707.213850-1-marex@nabladev.com>
References: <20261230145707.213850-1-marex@nabladev.com>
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
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document optional clock-frequency property which allows configuring of
the MDIO bus MDC clock from DT.

Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Andrew Lunn <andrew@lunn.ch>
Cc: Clark Wang <xiaoning.wang@nxp.com>
Cc: Claudiu Manoil <claudiu.manoil@nxp.com>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>
Cc: UNGLinuxDriver@microchip.com
Cc: Vladimir Oltean <olteanv@gmail.com>
Cc: Wei Fang <wei.fang@nxp.com>
Cc: devicetree@vger.kernel.org
Cc: imx@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: linuxppc-dev@lists.ozlabs.org
Cc: netdev@vger.kernel.org
---
V2: New patch
---
 Documentation/devicetree/bindings/net/fsl,enetc.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/fsl,enetc.yaml b/Documentation/devicetree/bindings/net/fsl,enetc.yaml
index 536dd6e3b49e5..61c8b2b911932 100644
--- a/Documentation/devicetree/bindings/net/fsl,enetc.yaml
+++ b/Documentation/devicetree/bindings/net/fsl,enetc.yaml
@@ -40,6 +40,9 @@ properties:
     items:
       - const: ref
 
+  clock-frequency:
+    description: MDIO MDC output frequency.
+
   nvmem-cells:
     maxItems: 1
 
-- 
2.53.0


