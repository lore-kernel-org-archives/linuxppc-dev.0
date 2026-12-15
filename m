Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7770606A32C
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoyL5XDh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpZ455gKXz3c9q;
	Tue, 15 Dec 2026 22:06:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797332381;
	cv=none; b=o0uuu+7f6JMihC7b4QXKNWNQtYsmwgpzKWENFtGYxiyXHgPHPUfHDvCDvxnMAKpwgYFOWClb2RDhGTnQXgmrfkSYp7nDLsarSIYUmcvLtdtt5IFMVtvbHYljBrnaiR83S7Tfj36y457MqOV9PcZHp6jbO99dm2dJ5wM85AIwJkc6ITrrPw8o7GBF+AxMESZxuZXRYrJI1KgeENYlyexcwUzycuaaYiRM46LFE7e9xl8VdrhbyCW75U+j7BJTch/OoREdeaB+bUgEyVoJ0feY2GVdCGis8KdKoy5kKzYA1kaUUSlM32zImp99rAPJivdXaXOBbvTuc8eP5ZGeCPzR8w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797332381; c=relaxed/relaxed;
	bh=7g2nKeRJaVsq0u6QH5XhJ2L+rEdH/KutAx3jpxOjp3o=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=nhCeK0k4UoLdpBKcpR+zpGNbW3iw39xeZA1cV6gb4KAxMfAbNcUKmUFVzj0yc7YE9S5k2/a2P7tR9j2gPkM/21nphVIan7SFvmDOhnDxcP4EHE9MoOnD8/C0HHslzJEMkrD5IcyeHqnTg/dSELBrCI845+v16jveTafxvYo2jBzc3Bi11b27GMNoOJIlCRUNhKAcS8GudyQtsu56SUPzvMOwLEis9WcG9GrsxYbBEM4OdB7XDELHRI2pwEmtWZxPEwGpJhx1E7nG+Zvg6o5+iwyQ7GSAu8LFtQBtoS0KXUuF2Rz8Ygqo9wG0AbNeLo4z//xaiHnqTUakq4BsHxoozg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoyL5XDh; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=laurentiumihalcea111@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoyL5XDh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::62a; helo=mail-pl1-x62a.google.com; envelope-from=laurentiumihalcea111@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62a.google.com (mail-pl1-x62a.google.com [IPv6:2607:f8b0:4864:20::62a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpYwD31dZz3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:59:40 +1100 (AEDT)
Received: by mail-pl1-x62a.google.com with SMTP id d9443c01a7336-2efddf749e5so5074315ad.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 02:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332378; x=1797937178; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7g2nKeRJaVsq0u6QH5XhJ2L+rEdH/KutAx3jpxOjp3o=;
        b=GoyL5XDhk8ecXnwIuJNyPOBoayb06LHFl99VVkacYDLfR6RzFli+wIU3eo4jCjVDNi
         iOu6Bf5zfJyI0738KGARSRWWWG9OqShqasLDeiDYCIYPYx60yUdXuFBrIPRaZorXTIu9
         BG8ujOI8q6C0kLtcuRONzHq5ctpC67kXfqts5KMz9vop/gJOERzw005fOFO+SSl6JgA5
         zPTqcLzLzfIUCe4+D/cM4FmnvGOAWRVN8zV1ojTEinYqEg57/eSgRNPmxeMn2Tzviv+/
         6b0CnLiMn6jfKK863qUZ62y4bzkuecxT0gYBxwLd0trm4OLVHfGoMolqWa219ytsGONq
         3X7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332378; x=1797937178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7g2nKeRJaVsq0u6QH5XhJ2L+rEdH/KutAx3jpxOjp3o=;
        b=ObowQAyxNlgJkVl7otavOkXJ3Uwfs6LZ56ytLg4koXORC7wwKuhTZfQ1WHkgwu6CXg
         S07tA0m/0jsDvpLd9kJz25bHZEHNZfFVtxLS1LvnvmTb59Cc88Txf+jKlFCCE2mjU5rT
         jCywfn+NxIz8EIrisMAYtwwFgP3dgd7QyTWpzWqcB4GiPaHurncWNdEaxebcFUrVHZ69
         WO44Nq7QaTSGBS2aaR+W8gARH8NAfDutJ2AjnbPCe2cpGI8hWWur+EbRvLcgSml2Evxr
         tsyiFa6kw0NRuS9xKVWlPjbKcrlBDVIFWhLleY+STygTqdh++ArcAAG6ffBiCLno3vEH
         vr5g==
X-Forwarded-Encrypted: i=1; AL+hErFt/75fBY+oBYPf1xZznLBimEpX0t/fJRKGbVMlyddnmeFIaW5FH+tlscHUs38CS8zbnsF3dcEOh7TGJTU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFRXgho1GmGQWMfL+GAAkeoY/guPtm04qxKNhU4+f1hlCXC6tHW
	YrsmSMIAO7z/gVV+rtg5BiE7zTU93lV2gHp65PMnCWgATB8Q8xB3+Y5r
X-Gm-Gg: AZFdTZfH8PBcQb9d+WWD3sEE3gSsyPBrLZ1pC+f6Nq08pJI2BgYpNJqfioUFHqbtslz
	5JKYLuywuUevA1JKewqliMG6f7lZYktwgzPLRUufg1J8EtifB4eWqhlZY8JEq5CkBLpZEMTy+N5
	b79Oe8/SoxBw+mawgKpKAD7DCD+q1CVojIMX9UKFEn+K0wLlM6ZFCUfdBz2kxiUdyfsgAo5WOOo
	k+HOWwOAtZq/V4mNqH9wiRYqaSGzq6a62zbyu+bjI0acu3FEdP5+rkwW7aTfWTLFx9+Exf7G5Zs
	dYlV7/e86JA55dazVb0jmZoCSCq0kFZpnSv+hixpfsuagjIYvbpFPHE2TvX8N35xNld/av80Jru
	aXiYLvh4L0kLvm+kjdwaVrZ4rfZWwAQActeJRyf/1H/tQVabuVi4tXOSn1x6Kw5P33yXFSw4VDY
	HflYYTPpOTWI9/nVVPcMGxaKH7ETMiYQ3HGz1778Mm1W3WL5FWYoSD6WGudniPRw97ROKkvtaOB
	1+AHtDPctq20jGcYpVMgYB9fhrrgg9NKhvC0S43iS99Tpc5oIsvO9JtA2E53eujaez4X+Bsnrmj
	dyz0w6jfpqcSz+kYrhh4zKMytRw1oIsvy1hdJc0uqJAIzfm/ch/K+O0niA==
X-Received: by 2002:a17:903:388f:b0:2ed:1fba:e5eb with SMTP id d9443c01a7336-2f504168c3emr13518655ad.27.1797332378030;
        Tue, 15 Dec 2026 02:59:38 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.218.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm15338875ad.54.2026.12.15.02.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:37 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>
Cc: linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH 1/2] ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string
Date: Tue, 15 Dec 2026 12:58:10 +0200
Message-ID: <20261215105811.704-2-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Add compatible string for the MR-NAVQ95 WM8962 codec integration. This
differs slightly from the configuration usually seen on the EVK boards
in that instead of using the SAI MCLK pin, the codec's XTI/MCLK pin is
tied to an external XTAL.

Signed-off-by: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
---
 Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml b/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
index 88eb20bb008f..c0a0a81633d5 100644
--- a/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
+++ b/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
@@ -88,6 +88,7 @@ properties:
               - fsl,imx-audio-wm8962
               - fsl,imx-audio-wm8958
               - fsl,imx-audio-spdif
+              - fsl,imx95-navq-wm8962
 
   model:
     $ref: /schemas/types.yaml#/definitions/string
-- 
2.53.0


