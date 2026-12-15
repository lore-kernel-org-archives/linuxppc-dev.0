Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2688606A33A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 11:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgPWUp17
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpZ4113npz3c52;
	Tue, 15 Dec 2026 22:06:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::532"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797332369;
	cv=none; b=ltACrhLHvvvsPX8UqS39CVWoxixJ9RrBQ//TIG/N+0pc7hEWjcmh2685APC5/2IwEoIUxfj3EpmtTXfqR9ve5+JigaF8LEaqO5f8NmWrP454HxcswUzO/a0LGi8PIXDEPpX3/EE/h7G3nqiyJzyTuuQR8DErHzIXxNEDhM+Goa3K0jGK1v/vSFHzJb7pp5i7fYzr6MgJ0rKJ3Zaj2jyhRb8kc9tpmBdPZYi154n4Su3eJDJvHMXbatDmLC4wimzAOEsDGJrEmwo9OdQ9rriqLEydpyZaRXpNvDrJWL1QwaN+uzIxenlMsR1qYlVWcqyqdwsECbuKoWaPvokJzHwD1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797332369; c=relaxed/relaxed;
	bh=t3GjOY2MYWQgcycYO5MnYqiAMBBLBHdPV4AOnI7clp0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=D2+uPYR8FkZttOr8NpZFX4M7AZgm34p/9fXoYNAl1brD2D+8UTri+vdIyPT1TzHRUwQ6t09mZ1L59t7tIDS6YkvqK5WgyqZzeYJmWjmqBVXBPoyY7pVQIuJhuDU6Df12QN6dzeAj/ewDa3+atvxLOgNnUxaw5k5tzsmDgl1orWMiDkFv7xHM+Kym63BD3mRs5sSiHMFsP7x02Fk4zUiBJ0FcaCvwOi2553o0A650QOysrtnox28yxpPOrqYfjMIY8hPjveE9huUli4QjM9NAxMAakVuhrRFkZEtrhfzOqUty5E6pNnu34fg9wll7gE/LHDhb5kM37UiuZM5dQg8u+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgPWUp17; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::532; helo=mail-pg1-x532.google.com; envelope-from=laurentiumihalcea111@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgPWUp17;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::532; helo=mail-pg1-x532.google.com; envelope-from=laurentiumihalcea111@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x532.google.com (mail-pg1-x532.google.com [IPv6:2607:f8b0:4864:20::532])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpYw107Nfz3c1S
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 21:59:28 +1100 (AEDT)
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso379453a12.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 02:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332366; x=1797937166; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3GjOY2MYWQgcycYO5MnYqiAMBBLBHdPV4AOnI7clp0=;
        b=rgPWUp17tdxUeIKdTwWdHvUNcx5yQWgFbMY87VFvUYKYAKdnpE7rh20JZwSIFRZaXV
         vVCjkHd/7Pa4k1+BJE95Z4xBnZPt7XlKrto4lIZEljOhKXoL+s2JGMMK72TK7sQ0NKpN
         AAxaoZcTRb1/KjrjMtDt/mu3NjgXaqz2FNnyMcy+ZOe8i8LaT+Un6mdBSk2saOSFGbX1
         30/HplKwRybIuVsYRURJNrVVPnDsCgVdQKKSlrKYBlfDeMKQcEtRZ7qpYo6c+kxWKg70
         nKnqS0tvYJnkWFTs+3ljWcSZUwasKAwKsoLY+wW0uzuFT6y7EN8W7e7EFi3fzNkNS+48
         4WnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332366; x=1797937166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3GjOY2MYWQgcycYO5MnYqiAMBBLBHdPV4AOnI7clp0=;
        b=XbNlaCU3RUJfEldMMFgx9KaPl02a1/MRicpa2yK+LYS/m6owT2oJvXS4H87c5JVy9i
         I+HKt4QVDZUXAgaXMtYJgx6bLKs0sN+qHYQwOoeP9q0Db62GjuLD0NOtYhVF80QYopLV
         kv3ekkE2nCV9sJ6jkr23Ra1ShamSxcBSUlxtuE/8HNMQl8aKEr9MZZGA0VOLli2D984G
         QkLuN5zGGmBLS8O6sRX9/Dp1qD5arg+3wpwA/ac23TFBqgrbOLYhlyvPgUStZSoZ7lIE
         9bBstF6OydBWqu1qgQTGk2ZYPVnWA/089pLb+AdOCZgdKjHFy9Hzhdfz5havLtYg38wc
         ep3Q==
X-Forwarded-Encrypted: i=1; AL+hErFYUaUNaI6VQIKFIxnE2HRBRG53LjGFlw1tqu7tsAAwgVeLudeSdCm2exE47P4BoxtzCaSf7HEgo4AW3yA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGXF5h6BSuEU8FN1EAzVJSfIsUjiM4hRiU5HXVuEB1DUXySXs4x
	bjSGYky/+dBPk4sBlkn2oj48i+NwyAbQE5W+X93it640lX5JS+5pgyKQNk6wD+7Nwwsg+w==
X-Gm-Gg: AZFdTZfvD1107Q2UtNau9Gp3S1sGtQs/n8smTZ5d6iTd6PlxMWXfEjz9EX7Ts5RKGIv
	CtsJg3PN4fqXy9djlABMVMzzwf/Mge9yH48E6o7RYkUfA6YpEjc1mPwroRUTBa9kUyZ+9ePg2PU
	l01zQ9BhJDOEyekRVt2xYptU6tT2u4Sk/CqB9UqFh2Q6JTm849bPXJM6BPObC8O3J2C9YR20LaY
	oQPwNgScbO42NyS0egXxfZ9+anP82yCBA/WSp4BKvCJtfy84XOWk6Y7gwGglzAyNHmczLYErJ+f
	sFc6b3iDSCJFpKhkwTRYsMtJM4kzDoKBsfnkEHaGPV4r3LkWkM719xp8hAxhRR33OBYwCfo2FRB
	spO50H7d1ySxo5otm3AHSAaa7plbhYflfmsuoEkuT3gAO5ryvOd8M8nTDCfOrSnbcZpgBRR7fVj
	KxKGufW3Sg/oXYETcss2mCqso7SioWy0bRf/XGxUCzB+9YDaQuaCznaVo2zqCFCXhDjk0YGZVjB
	V3KgVUSnaY5XIHolt47176vzeC3hPQu9sgD2tnoj1egy53icOkg+VUAUUPsLTyxwNIiKAZBuJ6V
	X6RUVGCQXt3MQhXikKx4R4rnfgOO3jVzpgfKimFFZ/BEvXmcb+/hcsx2gw==
X-Received: by 2002:a17:90b:2f08:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b8ea01be41mr8146749a91.41.1797332366353;
        Tue, 15 Dec 2026 02:59:26 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([165.85.218.237])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm15338875ad.54.2026.12.15.02.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:26 -0800 (PST)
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
Subject: [PATCH 0/2] ASoC: fsl-asoc-card: add MR-NAVQ95 support
Date: Tue, 15 Dec 2026 12:58:09 +0200
Message-ID: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

This series adds support for the MR-NAVQ95 WM8962 codec integration in the
FSL sound card. The codec's XTI/MCLK pin is tied to an external XTAL (as
opposed to the SoC's SAI MCLK pin, which is what you'd normally see on the
EVK boards), which is why we need to change the PLL ID in the sound card
and why we also need a new compatible string.

Laurentiu Mihalcea (2):
  ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string
  ASoC: fsl-asoc-card: handle MR-NAVQ95 quirk

 .../bindings/sound/fsl-asoc-card.yaml           |  1 +
 sound/soc/fsl/fsl-asoc-card.c                   | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)

-- 
2.53.0


