Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA961606A31F
	for <linuxppc-dev@archiver.kernel.org>; Wed, 30 Dec 2026 15:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gkx+MS2c
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jztgf1KxFz30VM;
	Thu, 31 Dec 2026 02:06:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798643166;
	cv=none; b=NUpLEj/Ck13t9D2kbEjd7IyXC02SX99YFktvL9WlKzaAu44UCnQxAyyGwjTL+S6nkukWdgDbkLfVl00+CWcKfpVi49az+IgzhyBv3TxHrVBzlEus7lIsDw08O0T+54b4CEozZdKfAWjyrJRnpRu/DbzG+kOfMoinn1w6eMh+4A+RNKhGZ5yLrGUPPQ6CKHOqYpBwV0VnrpXLhBxsy4M3DcenwjW34CFtTva7efnjSnrQt0bflFmWyqahIbibPx0hA9z0yB70ADzhhIWeD0+rHBDuHfJ7TEzTUH7KSkFrEtZaJD9+LX7O3F9VMks8ckk2pjL6dnyApqTErE3iUvq6jw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798643166; c=relaxed/relaxed;
	bh=yafGho6Qq/iIOoCS7dF3XeImYyZ9P7iVJ0qnZ9iLxD4=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=Tkkiw8bW+7CwroM5MlybYgI9ARkUjzEh2VjGkBT7C7FHTnDgXPTNG/BLU/c3cAiJnAa8ebW+p77zLYTApAKMtot8+DtA/T8WwjOQxmCU4rnUXxIoTZHG78pIxewLBzbc5J3lDa/T94WOzK7SRJsQPpKrbiWbPOyxBS1sEf6RWhL80/5Jq5RB7slJYEF7SMjsguYkXsFfRiMFQQKBTb91fl1LX9zSyDZtY/RR3bGXmY2XeEaJlSE1lydT8qnAlS6hfOI8VqRnfHiwZKcwoVEg5q0PNCvXJPE8TsctyOmGvS6zD5bQ9t1LMQ2+SsoDYJTt2C9bWUMbgHyJ5/UAu9Hb8A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com; dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gkx+MS2c; dkim-atps=neutral; spf=pass (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org) smtp.mailfrom=nabladev.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=gkx+MS2c;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nabladev.com (client-ip=178.251.229.89; helo=mx.nabladev.com; envelope-from=marex@nabladev.com; receiver=lists.ozlabs.org)
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jztgZ5ZTLz2yMK
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 31 Dec 2026 02:06:01 +1100 (AEDT)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E3C311037D9;
	Wed, 30 Dec 2026 15:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798642636; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=yafGho6Qq/iIOoCS7dF3XeImYyZ9P7iVJ0qnZ9iLxD4=;
	b=gkx+MS2cLhLUyQbcE1Xyr+Zoj9luXOz1Nu3A0L6HPhHmxf/Xy/+BA4rl470PUAe8hveG72
	O0XhjUVTtQ9wux1PGt2s7XbK0QFaYZwttiveTrbWVAO5hJcZ5kAoP9yd1bLXssI2qysRJM
	KgQla/rsteyyb+yu2w2vQSlz9051UlU2BTgZhi2TrQjKDbQwEX1vMdsc2aq8EsYj6ZXKrb
	BkLEQdk2PaXey3PV+1sW9rvQ6iWmt8x5BmQhkbMod3VlXNXKh88zu41BLlc9yINfkn9/fq
	nKlq64QNrGg11eP+o4MVlb34AZxtjVusT6pbFQ9ME8Qh9qOoPFrcnmldVzLaYw==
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
Subject: [net-next,PATCH v2 1/3] dt-bindings: net: dsa: Document optional MDIO clock
Date: Wed, 30 Dec 2026 15:56:59 +0100
Message-ID: <20261230145707.213850-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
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

Document optional MDIO reference clock and clock-frequency property
which allows configuring of the MDIO bus MDC clock from DT.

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
 .../devicetree/bindings/net/dsa/nxp,netc-switch.yaml  | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml b/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
index 1b35e4cbd0490..8dd39cee9e030 100644
--- a/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/nxp,netc-switch.yaml
@@ -30,6 +30,17 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: MDIO reference clock.
+
+  clock-names:
+    items:
+      - const: ref
+
+  clock-frequency:
+    description: MDIO MDC output frequency.
+
   dsa,member:
     description: >
       The property indicates DSA cluster and switch index. For NETC switch,
-- 
2.53.0


