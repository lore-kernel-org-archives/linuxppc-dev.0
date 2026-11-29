Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E5F606A684
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 21:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGZBh3Mi
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd0Tq51sPz2xMt;
	Mon, 30 Nov 2026 08:22:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795987327;
	cv=none; b=UxV8FdDzGcCK1FBVfUfsmqdVS7JlATz0ewiL3/MZxxNqwEn4n4mgfE/lEj7SGcB05aSlwM2ha5cRW/gb9aBdf+jQnlU5Dcsc2qbWNdfbHXyNA25lEwxnt0TYNxVhVKPHhvoIzsPwVXhkMxGM3f8xXHrErx185Dk4VXOr5MAEfbfJpXbNXXcYuYO5MsHyJby/tmvunCa87SUM9GXX4JYNEHeQMaPl/FwGVJ8jG/wt298oT71RkjZcpcavJJR9ViskxkACR3kppaSkAVVbdjLVuW5TcnaqdYq88QKfPcNMyqe4gELxRFoGdSI6BqKejRhg26qjV1bTGLpWrpsuJerAtw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795987327; c=relaxed/relaxed;
	bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=QhyJoZq30cTJz8vcoAXLeAFHU+DMuRvdL0Hv6awLddj7QIavh3dArMdg3Ie08kbZCrOLW7/qCSfNrWgkhRnxT9L3J1LXv1Pq9LeNf4rPkjBPxaNXxP1J6/M6+7ByypSpiaP253QJMZszC38B6QMfF2Hgv4ZXMcvoUjEEFw0zHzfBcYsSYMaZV6W5jRBYac8juiMySLWP05fJB7nWxvDxymUtICjvPrtQP5oiAf1pAcgOFLe3rqH4NjBidB31SDC9Nu4Jrq52QJVUlcP4i8ysZ6DmhphtG9Gri16wZ9sE+jw7r2C4pOSZmDYO7silr/jj6hNMX5MOxPpOVYpFWJQEkQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGZBh3Mi; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGZBh3Mi;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com; envelope-from=lefteris.koutrakis@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com [IPv6:2a00:1450:4864:20::329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jd0Tp5CbVz2xLq
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 08:22:06 +1100 (AEDT)
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so100252505e9.2
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 13:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987323; x=1796592123; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=OGZBh3MidaTvsKPkYvBC9SDq4Mqnrv31Ph77y3b+sceh1cKbysVW6J/jyH9F/vb1oD
         bHZTP+qYE7QpMdAkEu59nrO4aogt8LY05rj1GbhCO7BhY7rbmWeFzIv+mbmRzASegwn2
         BgRS9JD6W4xLa7IMOemQP1ZnsIY8x1J/wWEkQZoTDTfpn8JMK3g8oBJtYNFWDrc4nbCP
         +5mnkE33iJ8jyUq/l5ZK2Kx2BizD2FEd5w3ShH8QpJSgjn23Xbb8eVa3Yu/1rBSOJIPg
         yADlR1Hv+42s7Fi33KVk5cV52H0acFNemTb3ntPvYd765qDsfRkD0gThNAkOqnWZGTy6
         8Tww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987323; x=1796592123;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OE3A/vZJNV/YisOClcXHkNFadBi/E2qVOntokV9x424=;
        b=h9iIo2w8QFLGdl9Q17bhHNr0AEX7Z/pjxNtgfEa7N+fp7dgdIV4W6s5Y2LkCtJxufK
         F52oCojylONDqNKrDB02WpWNdUJXWBayQUxt1UcLCS+Q3yuz7LniUpzBbj2mQFUhHm6d
         zG7fPc3tBcf8bk/zlrR93kqhp1BYJHv73Q2IQt1bN2to0dhpL5DfPVu5iLa04k9I1mL3
         xY67g62FK1tpmlf2qwUxlotn4/xwem5Qc5z47u77JPCSX5112yaa/40aOUElxentMnoO
         +5KYHGM8OngZEQ+4tXVt5hfJkWhUydM2NUhpNoegfkBmCFd58ntCsYNB5nJrl3rYVRV4
         QIVg==
X-Gm-Message-State: APuU4Z/6tPgbjVd+dice0rART323ozEZ38d5DSq6bJPhheIAEyXmiwgD
	mQHb/9D+gQO/IwexwI2anceMxYYSo4wD9C0EzHW9jIxAfGyQJXEHwI+wwN/gejyu
X-Gm-Gg: AZFdTZeQYc8qn8PnDPV1800wttjyXF//Rd/PmwijnF0RBo71lDF2LbtKe7bBdLGYSTh
	UksFj3cED/eWmNaeZIoi8tcmy/wK+19bKHWG2lBfEW1CnZrkkB7SFQPYGigG8OUe+LQ/iWv4SfO
	epHHjDkSfglaOfyskZ88iBSCw7k48WyuA+mliVMiuCaTNbGRhww5v54sySJk4r2BUQ7u7Z0Tjic
	2x1Jm2j0Az8HwvQDNLs/kGHQvtqnF/G3WZN6hUnArRYZyxPFeoKcjfsfbVnZnLYXcthHOI3Tfob
	Bij8jrjUi0ZPoJjG7cv0VUnRNig5y0nMdczUhCA5U0zkm6mcGWA/QmrvgIczgImalmgCeB+m5vK
	vOI4RbW1ckyjqEhgIgRxaleH0TjZevbcc5QDn7AGaNpRqqrpXGq3/S4x8BN6UQOIznv13GESG4d
	9CUca1Pi8gGG54P/AtgzzS9GwkHrO/pgYvXdIFsnRePcLnvIh7rVXMGmuGc9bo9Ij7CveG5SHK3
	KeyPT3cz4ywYsZZVSENIOfD3rRFWk1IoXaReKqZNJXM5k/j0kHe6C3/2CgW69706f8bNbvT9TPf
	6B0T71EUuMiz6bdt6ZJDW/Grv+GFDzpo3awKZwHZDz/Uf36QSRNgO2OiVouJAPLNpuHm7s4UR9D
	cvOxl/1ENe4JXi9WXpNHI0VAWYO6RBjlwSJAoIPb0w9TAn4++bFyYtq/i7M4vJwOI0hCMGgxWG1
	b/Tf8K
X-Received: by 2002:a05:600c:8210:b0:4a2:1a:a116 with SMTP id 5b1f17b1804b1-4bb887865b5mr625677655e9.0.1795987322924;
        Sun, 29 Nov 2026 13:22:02 -0800 (PST)
Received: from kali (adsl-94.46.190.7.tellas.gr. [46.190.7.94])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm580735205e9.2.2026.11.29.13.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:22:02 -0800 (PST)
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
Subject: [PATCH v11 1/2] dt-bindings: vendor-prefixes: Add WatchGuard Technologies, Inc.
Date: Sun, 29 Nov 2026 16:21:47 -0500
Message-ID: <20261129212153.2663628-1-lefteris.koutrakis@gmail.com>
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


