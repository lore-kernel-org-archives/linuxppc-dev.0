Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7BD606A6AF
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 20:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEfx4R5C
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdZcs73rlz2xyh;
	Tue, 01 Dec 2026 07:00:13 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::430"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796068813;
	cv=none; b=BheCfwPvo9rJ3U3NKyKLsjq9BsLqFpQSTXD0RySThqx4v4B0aC+r6d8wJG4XTLpxbK2oJzF+lJ09eVh0xROyml3U8/G47uracJ0/b6GAQIGaeMrFTB5YK+h8xw6Jy0zep8Gl77qumG2NoY+N1gChCyexDfsYO4TcxIHxH6vSHWsUr1/qrDO6lMmUajaBFwBPwg2X03Fp36yUb17vdft1msIEJEB15aImB85MOTNiRiaVN2aVP/KIOVT7N+iraeirVjCp1vGE8XbzKUGOgKAdSwwiT7vKxFV/0NwdcnRm5PrZ9gnHDZkFGlro+cnUb4HNMp23P8JQfoRiZa8qj+/hMg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796068813; c=relaxed/relaxed;
	bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=ZmzjIU4YnIEiTbPcpqaNqEsmjFtBu1t4nZe7u4P6Ni+5wtN/twhjmLK9KdtkeHz59ytC9wZvsygrxGw8aMnveYwKZjOwic2sH05SjatD+RQIMqLZ1QJCrx6kWXM8jLZQnvaYJGleDSYzYzpWhHM6icZYY23b+5cnEgyTZ9ffkdpcePsZXckLr5xGcidDGXgdhUlhCsiELQH1nVbHuLr+JC731Ww/ePgE80p0eWGg3LYESJH+o10k3EpiNm4ffzGHsRyHORe6aQqsYG5s4W/A2yP9ruOZSs/rVy1QmGIsSy9j//vmxah2oWk5238fXiWUgEX1c/Uv+4Lyu9uEkexh9g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEfx4R5C; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEfx4R5C;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com [IPv6:2a00:1450:4864:20::430])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdZcq4rbPz2xM9
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 07:00:10 +1100 (AEDT)
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6971499f8f.2
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 12:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796068807; x=1796673607; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=SEfx4R5Cv0N003ludtqwzil+Z/lUIIbcdZ0nEW5skxaV06ii+zuIu5sTasA7KM3Edw
         j4lZbVKGi3p2+NQ83OgzjZlkSn/NDZXT5espUG4sLXmkQSNMd7DUKi9uLt8zo94xEuWH
         W7SNYhZFUN0Txn6f3qlPBnC+m6wZMSbZMaY3WRVnXgQn0qPNTNHUURAnTGipVWvYjymL
         Nq9tH4iwHbt845ADBgoIrEvvRXHwx9eJ+zVdVobny8/TzY9HcCs5Tktnn1kylStVteZl
         pG3x4SmtOhC3HeB6J8iZBn7Zdy37qAJ5FcUKR90m2r5+pDC7plYqtPxkmXpL+eqU+Gx6
         WRWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068807; x=1796673607;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=vRkXTPYuode0PzvbF/KRoTwWk6cWys5MmLqbn6L2VciMf41IW3o0ceLt5ba9ZgGKvX
         084Bi/fMv95o7l420FQevMskxdVfj7L0MvKTHw9lj1OukV+lIR/Vh8hR8G7X5YNBYIzs
         Z1x8N2nuuDuMiwgCdTyXzcQ2p/moyN+rV1sdt5NYbC7EJGk8zefsGuABcndwgtpkb3pL
         Px00m7FVO7Wn3uqnT9IQvvGO2AX62vF54Tn0HjN5ppricYBXrmZo6Ll2OLgBAqpHz7W+
         EHuE+4ngPJFwKC3QWRvGDfDXSrqnSa400Fe4Kl2WaWPX3FfvGvWDrOhIGuZeLoAfkxBC
         SC1A==
X-Gm-Message-State: APuU4Z+t9sJOqOQHuanpMFbNBUbOaTbcFW3n/XLNiDwRNYxYvtvIU1Oc
	jcLR2jAARNxOlWOeHRusaoPqF8mC6kHaq3AOnf9EpfHdhrIe24SVhhgU9LulFj86
X-Gm-Gg: AZFdTZdsiDXZ+c6t8hF0nlSAQN3Oxg8bobLO3CO86+zKLepXwozyubZP40CZ2fTglQr
	Gba73biwidQwZjx7DTt8m15MKA+NmB36qAcGc04t1oextKp/0INxi3UOxs8sEIxyWZL1XUO7T9H
	vE7od0uC06dWlmbKcFMdPTa+bHau/5/h0HKI06oPGzpB32d4gJM1rm9zEaRgLKD5F7aV8m8OK0E
	wjyANd7hh43fXwIA6qGfEwOfjx1QRH+wv4nwx03R8zP8aA5CiTpF3LiwJUJS0UVD3CunwUtyLj5
	M3ayGl1A148ROFTWUBaIb4eRKsQ0Qwytkqsqhn8cjoQ/F/mE36TeGoM0Ix5k+eHxLwzkfVwYrhG
	EIichPNLqT8YWeGYQ/vXxP5sHyCj//toAW+R0pyDwkiZxce8vCOX+cJC572GcHWRZfiZ3cGr4O9
	F3htP+ZPBEkTS9RXwLXuDlHdKle2eSK1k24iqNbd0Q4DPOB6JhmmR54U4bNVm6rmoWQiK3Yks91
	xbt1ha/DQIsn08CLJPpA9xmCwUyqBlEZ9KQTXviKDyPIj6XjAiLZlgY/8UEGNCWasvPJX4xj5Bp
	IhPazaOex5R4iAOlVrwu+eKdxee3oPmGxLYVe5zVt64QjDrGkKPW/fecGrEDbVlCFHam6e1KAPz
	2PQTclaOYmLd/pRqiBI1oJxLAFhMGSdfatnIc1g0VC/1dQa8DPMFTz9TYfN/6o2pfCcUPJwm6Dt
	3c8mSO
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr68620413f8f.28.1796068806381;
        Mon, 30 Nov 2026 12:00:06 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm66626491f8f.51.2026.11.30.12.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:00:06 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	sashiko-bot@kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v12 1/2] dt-bindings: vendor-prefixes: Add WatchGuard Technologies, Inc.
Date: Mon, 30 Nov 2026 14:59:56 -0500
Message-ID: <20261130195959.3425224-1-lefteris.koutrakis@gmail.com>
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


