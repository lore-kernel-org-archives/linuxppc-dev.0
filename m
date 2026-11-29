Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DE7606A321
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 00:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8yd60i2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcSHM5hD2z2xSS;
	Sun, 29 Nov 2026 11:11:11 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795911071;
	cv=none; b=n++yhjPh75X3NjIFH64EXQipRupETfp//O9+3FDNqgHBoLOCyUxVqtxAFN1vITIGfEsuCfqN291HyPZG75C3YjPitfL+8JifMPPYrn0U++u0icFPIt1Ft3y86snAXyNpfIgYi52646dUCJSmt/WWOspmp+gUfFA5KytR/QLza7gBkNrXXZEflbnp4CxCUPuQ09UUR/VzhBst9ObBLOoq8wiwp33g6yRAPTtuHQdXWclsOOZ+6/AhZMABRSn9IrLhBaWu6i3XF5/hAW5LDhLX+51t9lmd+xxSeTjWdx8QZlzP/eIxteTBa4yfm57mqYEFAoaRMMY5VSy8F6bZOe2kmw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795911071; c=relaxed/relaxed;
	bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=deU128swrESinP1BXZ9plNIVRQAgBpmwL3f8K43nIlSe+mWuFKR1LDyVXfsEDYRt+3SFL9OIB0w7sus6B1sq0upHbhtwkCGKK8tZX00WWn2XikPLVMxqLqMP3cchjVOOrmE871ZxXF+J5b+tDidAuTz2LNtlDVe9XMb7Dl9oNUL68v/VJxk9s2WzUu0OXk5s/7GKiS70PHQXUEj5dohLFTxEt5UJaGMUlCZ8QwDFLQzkvzx5HynIABkPLfNIWNJd2oo7H5e5yn9ICPCg7jGCfAwyx5zLRynpL9Xq7ChB57i4Xmxy4YCkRovOEZoUS7+GDwLCybGOglStGHsazDX9Kw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8yd60i2; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8yd60i2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com [IPv6:2a00:1450:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcSHK3dhlz2xGF
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 11:11:08 +1100 (AEDT)
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4aa5833c263so8955118f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 28 Nov 2026 16:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911060; x=1796515860; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=I8yd60i2dNOQNtSrhaldi7b/z6u9XSMkBQJ7OpIr6y7hVNC5kLzG/m6HKaaWt4KoAb
         dqTwTNambI+vLPvTVjAdJBIOo4z9c933lQAc5eyW4YlEDFUXyP2lD1zRr0pSvnKlFJw7
         6ilGP1CMDTlTTF/Umwf0t1I9PNFGUeLw6saFEc9GbkVBlPaGO+evXSXEQBTOvmWDZlYp
         cJDpXVet45Yz1SuqP8nDeVGPHWB0tLUA9+DgpG/TCSDozLBXowz9NKB2H1Rh3aKKcr6A
         8ahVFbkJEcW5DpUg/9N1/0nc/QW6Vu0TTgFs7OLtcnVXQO8JqoVL2RV18F1FJI4Xzeg0
         2oFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911060; x=1796515860;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=Obfo9N7lq2gzztRvGypz527B/f2rt38Sw4yp3f7ePYYmxxrorcxjKasDvwTam3BwED
         5xcRrOMoIKZrv5dddOMB4zz9J8i6wys1H6tXbfZPVKQr6y06qme9Ue0HmSAD3HPb7dbl
         /HAukVq1ZCRhyChL8FGlweb6eaV98x6nx97JgTF+GaNwd4rfebU1VfLwhLa9rdzfndyc
         SDzDv8AisQQUMl3KO3gsLur1frEzHgy2xza7IKHvCgSj+UofMUccMwkZPmI7c8EsKxAv
         JCiu+So06enwqelklD/BZCyVNd2VHqPfcGYQReJTQLh1kJ85QZENfepVszTEfCIGIrAR
         9DUQ==
X-Gm-Message-State: APuU4Z9MRcPILoPxffwD2FHlE00GkUrryLNPcFBGrZb60zgeO3J+ZrQi
	NVNGNaw9pL09ImqFJF9Ul9p9mGagvjoAgzjdWJL0qxS21MvyuZbczX9FiM6XPAFD
X-Gm-Gg: AZFdTZfh4t7McsMxOlwwp2scQ3P2F4WcOMsB2HoGJ+zhC0KpwTFQQ5+6djOvR8OcJ21
	ZEk/yCFRrLoPEEOzw2QfdZ0c4RDSU5qjd7xsvlKF25BwaJeoq2/izhtfXzkUDyv1t9Oot8dK/wr
	ZYjrQVCJumE+Rf1uQu8G4JO0OntARWb9zwZyxMktqE93MDZVAu1tizpwg2zUD51LqxzfG9jLVpF
	5cLFf9ewpBbn2AJUrFoa0NAxrsD+DNAe+vv1Qm+A0D0a+HXTPdPGDGD3T5FqAPn4GibB8tg8BVo
	fd3pMiS+hbQ3G6urGr0qJ+RGf+K5Pz7mLxn8zLqJXDZNQT4cZejZyCGt8TMrdpN7erPkcNqvgpw
	4lVhEK3MSN0FrRWOyCTpWLANWlPhfrovxTCyY+x2E1j1O+oGQVJ50cJVfvZxvqWoz6tX/01ahde
	691Mr11vQAMMfLWC0W5gimnltH8WvaN12jyTCeO4j4dvSzN5ebHj9ZTC3tPg8WnCW7+uohLj+zy
	gBZ3mA9a6MPJ+cKx/1kRwi/iiOIYJeXnZpD0bUQ3EjUaMqa+cV4nQ5GCQAsV01MJQA2lKyCUmkN
	lkIQAnfnAVFmEUtUN2jhBJHv2DWuLuJ/+2u2k+lhkQbW4EZI0M7iizj6ZyGcz88+//CAVjAgH8a
	iNhe7qeTkbqjQkBPsTLyUHKzxoHTANxktYYoGb7hEXjMqh5/6ZU8nKrDA+OV6VL1IQhZbFvyNY3
	/wv32G
X-Received: by 2002:a05:600c:3511:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bb88828304mr610231205e9.34.1795911060047;
        Sat, 28 Nov 2026 16:11:00 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm874384555e9.12.2026.11.28.16.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:10:59 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk@kernel.org,
	conor+dt@kernel.org,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	maddy@linux.ibm.com,
	sashiko-bot@kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v10 1/2] dt-bindings: vendor-prefixes: Add WatchGuard Technologies, Inc.
Date: Sat, 28 Nov 2026 19:10:53 -0500
Message-ID: <20261129001054.1546828-1-lefteris.koutrakis@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the vendor prefix for WatchGuard Technologies, Inc.

Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..898bb9396454 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1891,6 +1891,8 @@ patternProperties:
     description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
   "^wand,.*":
     description: Wandbord (Technexion)
+  "^watchguard,.*":
+    description: WatchGuard Technologies, Inc.
   "^waveshare,.*":
     description: Waveshare Electronics
   "^wd,.*":
-- 
2.53.0


