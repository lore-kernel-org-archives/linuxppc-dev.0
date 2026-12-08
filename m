Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CA9606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISVfL3BL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkGWN2rj3z2xqL;
	Tue, 08 Dec 2026 22:11:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796728304;
	cv=none; b=BcjMiwNK7HG+bAE6TDXwBjRRyB7MGVFvBCZYq2MupQerJ6C2zz88OuS0XXbYwobM8TNtPZeotY2h2HnhqPz1STLNfeR9reoQcnzLQddPckLUhJzZ5HeoN3kVcifgPmznyoGf6+tJjdxNiMyws7lEgGMlM/x9Pu/wTL7vgYhBChmDqrKG9YG1eN/cSkCvyJhKnStJd0Vl4S7hAucUicJ8HrDb23QoOzXiEUsNSshM16mxRct/vRgppfDs4p2r93aqpWpOnb+kFTmvcuxOW9BiUDoD6luab7+siR1wmfVwVs3kBWNg5JnElYvooHNRXkll/HYxVEZPJQ87gyIOo00HkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796728304; c=relaxed/relaxed;
	bh=VzyUCNJ5pemGSvHxywLwcc87BsBzyjOPtUPMvosT8JA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=NepsRn8kJ0+Zu5RqMcIeKcAPnR8tTbwgsQsj2nivmCfGMlk3OhmpnjLy9bZyuYTrzup6Y4Uama8mW5RoXChlaeTeuTgn74vNSRisTJtIc3C4+WJlLgyO20KQUEgpCbe6l/7FEHel0jzWXUHTL5qf+JV/0hL9Mdu1FN4/65dv3nxbgI5SJDawVQKw8cEgHL7vi2NQWS7T0vXyMws8UDrfNsdzG8OwAb8NBTErdl5jQVyjkgXHbmJX22/SYl9hzDyrc8zlcuTlCDtKGbl8jx+7fLehBg5/YVBWxxou4xcOyJ2Z+enDUostb1iU/LfTHJ5oN9sjJwf348LEwiF+tGZBSw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISVfL3BL; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISVfL3BL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::434; helo=mail-pf1-x434.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x434.google.com (mail-pf1-x434.google.com [IPv6:2607:f8b0:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkGWM0spcz2xSF
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:11:42 +1100 (AEDT)
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1257444b3a.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728300; x=1797333100; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VzyUCNJ5pemGSvHxywLwcc87BsBzyjOPtUPMvosT8JA=;
        b=ISVfL3BLziIvUh9YdqItxnI9L4UGi9UEEnYZugF3wQkR208penuJx2ZYNY3pE9Q4aV
         g5CtgvpeDzbxvxh5GGcyuO8ebTAorMKQq78VombLswXiYE6PMD5HPASlZsDFF2+RHmZj
         uA2Ag10sbQq0D+ny7zqHOIXgW/ZOk8VSaL6P/eyo/0lE1eJW8o37aAF3gwY+VsljjjXd
         OciA2MWaP8l82B1pohTUQJI2uyDg3+AXQoJLr9sIcL2BpeobwuP5XXU/Po28ZYFOY48W
         j9D5ysI7bHSi/K9AmcfMlwUoKBkE/dv2m+UIxBToTVGxuvcYdXHScMSW8ACNAhbGR0t+
         tT8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728300; x=1797333100;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VzyUCNJ5pemGSvHxywLwcc87BsBzyjOPtUPMvosT8JA=;
        b=AXWx9gL/ygirC23wylkKgVguBiGZN29KjIEwV6WkQFP7GGUxrkVLCwF2Le9zu3Ndxw
         7+apPbquw8KYYrMUs0ANgIb1/RsOuwfE3dUXCm25Ud0YTpn+V+JrYua6yUlokXNhMMkw
         YKjt4hRxVCTrAwZ9qmYmED+3JhxIhwCwWkovHzIANAA78Jr6NWQofjWqzSbxtKMoJMX2
         1p1xyp9GF+Sg+T0uVB7mUSqKL2u3gwdHu71nxMExopCgZgp+v9uh31+i6+kdtkYcWiMN
         8lpwt+8tQD+9BsNfoNJHWY/lWYF/9xgv/tfTvqt82AAvs9jNbBQoAaIfXhDHHIltTDQ2
         Zv3w==
X-Forwarded-Encrypted: i=1; AL+hErHnwnNYHvb7YQVvWNicClv6ehAiZ60zQt8htm2wKybpNqBWh7Aa9dm/LCgm9taxo/t0YfKHNLgDWRoQtdc=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8i2ojlngVO/i9tQoJ54CXgSxGDslJgHe9LIdfzDL/6WYFhP++z
	jldHbfvJyIdYGfiG/Z3DnGo4WzQGBrj2bZV2yjLMVKe0525Fv3nIYfuq
X-Gm-Gg: AZFdTZdpjnzQ1wVroplHjvJh+m7PBs6RlBj7gvfC+8F/o9HYYoleebDpSykJzrQQ3gs
	OZ33aCU/L1KE9IPWby/VCH/7h0xy0qaEZrC3YQ1YCeUpFKWk4ozLtyHoMuga0IHvwo7g13ANdPn
	jdZ/EaAvcf4dBlCYE0GbkLcwnoMWOuHSAhxbBWxNQkI1w0kIHZWcGJGsh1W+ca2clxt1fNNdYpy
	cewFU8I/xowToqfAuHbfplahY3zSulWHaFwfdXoVdbMekoRgnlDt7YGleTo8Re4oN6J81r9JekC
	vU3UFA2w/kSbLqBF/meVe6rW2b7CZl7+EmlyyF8Pn5MSc+Few56EpCYsO9afT+nID5QZrPROqFt
	r7V3LgJ3dop27W3mr4cqOIhbWXDB02uy/Hzda5YRwxqgP/cDTcyMQnRfcpQ2EQyBjx89KKiHvFK
	ofAjhO/lku2WbrZN+kaDw4gdI3d8/pNNvOOnNtFOGnDIbUVq9CtVmpm7uOMy+PitpyRhBySLRM/
	ThkE6wcjsHltS9f4I0Y0A1TcLkbCPNUsXnTFaJPoyn3DXA+/xXtuVuZv5LO2YYQ7p4efKJPS6yv
	9fbJCZoD/Q9d51/XiMwwyZjkYbNg3kqvm2DEukBSjWdf3uu34KGnSXBojqkXAxLmtzSAcluMPd/
	0LfGN5EgBWD7C7LftoT66C1IDZvjDpo+B24wN1UeEFi22
X-Received: by 2002:a05:6a00:429b:b0:8e2:1ff5:130f with SMTP id d2e1a72fcca58-8e21ff514b0mr5048406b3a.32.1796728300147;
        Tue, 08 Dec 2026 03:11:40 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0daf71c7asm4237726b3a.47.2026.12.08.03.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:11:39 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	Chancel Liu <chancel.liu@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: fsl_mqs: Improve resource management and error handling
Date: Tue,  8 Dec 2026 18:11:19 +0700
Message-ID: <20261208111121.58855-1-phucduc.bui@gmail.com>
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use dev_err_probe() for initialization errors and
devm_pm_runtime_enable() to simplify error handling and
runtime PM cleanup in the MQS driver.

Link v1:
https://lore.kernel.org/all/20261207114353.491662-1-phucduc.bui@gmail.com/

Changes since v1:
 - Add Chancel Liu's Reviewed-by tag.
 - Use dev_err_probe() for syscon_node_to_regmap() and
   devm_regmap_init_mmio_clk().

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: fsl_mqs: Use dev_err_probe() for initialization errors
  ASoC: fsl_mqs: Use devm_pm_runtime_enable()

 sound/soc/fsl/fsl_mqs.c | 52 +++++++++++++----------------------------
 1 file changed, 16 insertions(+), 36 deletions(-)

-- 
2.43.0


