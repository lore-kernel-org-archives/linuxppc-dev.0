Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C551606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 20:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f4ozTDA+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjtqT0573z2xjv;
	Tue, 08 Dec 2026 07:24:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796675060;
	cv=none; b=H1m/3dAophthDUGiaGPXzdPdCt5cVub2QHizDcXH+7IhNzZFqPC5M/z4RDhVEH/F8NA9dDVK480bxTTLxbt5jgHmsFajH7/z83E4XGjzlfLLMizrWGQq9bx+NCNsZvl617PfatrLLPDvnQ2L+3fsMhHPuOIbmV4mMk8Brd89TISgMCgP3h0VlwZ1zDEV0wlyPtVfGe+kjADSDxaNfwsD9c4nVGP7p1Cq21QzxAT9wjy83jTiMDMIfpMRXGUrfEfflk9XgLFzy77FcjcBzhTGzbrOPU/cy4L0rLUa1YMu6AsY2yNc6PVKp6LZCjvWJUwbajFESFzCdnTPZTmFjw2B/w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796675060; c=relaxed/relaxed;
	bh=4CfBP31WoRMuwCYXzZ1omSIBfaKYjEo8hnfiWghXU5M=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=JBCrDT5rxWh2dUcuePLWkkAxvY/KSe5TIv95MBZ1ARWECot7oClzSbbhXhEurkNwEGxHsG9YLVPpJ4s5gSwlQbWYA6LsgVKgsTaMAJKi3WvXEA8VbLi7ATLPpnP3b+tMjehrWRqmCBDgNtN6pv2TB504/hymRtzUDxovPyLH0tGAU+kUtA1kG4a3nwvKolFtC26tUYITQM2DigO8jiDvWRxKJrtfhsbYtzeXXxyqv/j1ZRzEu9QjQNnq2epFRPyIUe32S5los3d/B4X2tZw3e8BK1vk/voetY+X2vpOoBeKSGEOV3Tcek0VlOZKJzKDzfH5H58gqZyHJvJy9/mfSvw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f4ozTDA+; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=f4ozTDA+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com [IPv6:2a00:1450:4864:20::42f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjtqQ1nRMz2xjQ
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 07:24:16 +1100 (AEDT)
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2214664f8f.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 12:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796675051; x=1797279851; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4CfBP31WoRMuwCYXzZ1omSIBfaKYjEo8hnfiWghXU5M=;
        b=f4ozTDA+QluCxgHnZVG3ZwIBx+AEBXFJVFQcgijQ1RDespBk5tcXEt+EbwQOFlDD0x
         je88T0vB9sbB8S4EOPzQQuowzBroZDhc38zEUGqG+1+rgn4JBBnrywZX1gF+wxRTDoY2
         q/htUWjyZBYy3AusFWEp2v+xWiGyJqh5JTynsaJlZI83/kHyFL/Il1uNchJ5B+3W9hqJ
         3Kaf4QB3Kno27E370atEO3cLWcfQQ6Ww8esF3jJIVGwyLHX3b/IYhBgINwjXcK9B42+F
         Y2gR9OvFl7Za2qhxEIrATlGNzwFK6YTNeeYHjnq8+xG9NEWWqR0MvR7nbVvIDMC8/Xx1
         ShzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675051; x=1797279851;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4CfBP31WoRMuwCYXzZ1omSIBfaKYjEo8hnfiWghXU5M=;
        b=KjvMierBjs3J0P9Cxet8VDRIvwYjb/oDQeUvFYRW6PxL+mvd4yhfV0eik6BEeSAAAJ
         vJxkUqkbsENpmHvXoBDgmRFPhMXalMpvL5YINi4m5gHamgPotghKcZCcufo1ZDv4nb7Y
         Qg6+kQbmNRqdNC6x5/3Naz/hybZRJmqgi30q/P1uNBKJNrrm31AnA3BQFAKEtqsjt5Rr
         O2NK012bBovR2W6/Tv5JSb/JiEJo0/6bpjqPiccIh9LlypB1am7mipViWtW0TAgnoA/2
         bRUMor0Z9o1q1ibl4wDPpPP77PTIxEd/bg3kj95TkJ8dfgcXy6PA8LDxsyodr5gjVEeB
         1uqA==
X-Forwarded-Encrypted: i=1; AL+hErH16dRli0inFslXgW/xdsdseQKffqH9lLxefY5rFxCtYV9awOrL6feNzdU+BF6pWcchyAn7i/yqw7Y+llU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH4BTEHxpMUaHQqQqrMdpq3zZ2bo19R7+wnCL+cBidNiGCNyBwi
	1Za4inDF1bB5bxvJ7m8RRmr0d4brM11SDBrHZ4iogn3uQGdvbyFpEIRCBypoWDGAKQQ=
X-Gm-Gg: AZFdTZdTzICsz3syeOyC4givbS0uZdrH73yTMlM3ZWBPx4/KWxkkfriSL9fIfD64P5L
	xQ+TR5BW3Xd0yloITnuqnThe5jGHq6x2QRXT8zssSuLcsj2gUQufH7H6vgzMWOgzsIkyuMLAzq1
	grUdZ2hInZn1bSnAhon4ymTsebbwoGcIz5eimq8Kkdgn4D5GbM5wOypu6BOaUP1aKvbc6szMcMs
	l8LhAf5YdvrMoEHo8YbLjXi9xyCUWQrhinc3Hz6ZHs0HdcV4AGQ80aHOdKtydoICfQu8IFSs3M8
	U9tuAgEhgn2iyBg8RgLAiEFHwxYRI9lrpl2vOcrLZ7XOdAMs56wNBvj/daAD9gEKH3ZkZP8iXyU
	t5PxVFWn6yP9GFwKDaqcP7oMCJZsroq85quySVL1GMRLEyufqaOAdg7kRWi5pRobwOTZwkkdiYJ
	ZhPNq1IYirvj028n1NfW2D5x3j9uAR2SNFn1TAYkH2IC5lEPzR65bwyrIvBJpRRJvRtvK+76m5k
	3MUAxKVea6niEN3hNTdRN00tbqrJgxZXVfVo9fk3+ELeqaBUj1rivejUeeh/iXZIkA4+ex7jY/F
	eZpuf7pVdY/1Vj1L18HwcLRBAIAI3Tyq9oN9nbbL/bPRnFUFb9o6i5y1/Khk/wZ66QKR7kgtbNw
	=
X-Received: by 2002:a05:6000:2012:b0:4af:e519:ccd1 with SMTP id ffacd0b85a97d-4d1eae45707mr22419203f8f.49.1796675051464;
        Mon, 07 Dec 2026 12:24:11 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d16e29b89dsm28835773f8f.8.2026.12.07.12.24.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:24:11 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	"David S. Miller" <davem@davemloft.net>,
	Andreas Larsson <andreas@gaisler.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	sparclinux@vger.kernel.org
Subject: [PATCH] vio: Don't include <linux/mod_devicetable.h>
Date: Mon,  7 Dec 2026 21:24:01 +0100
Message-ID: <20261207202401.1830399-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2586; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=owDCkaPwFoxVFRnsodwpgaIlNSVUnzrTQRHRFEBjoLM=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFxXi/jX0o0gR7DFgEKg28daNa9uXLiwi9mlMr geyOmQ0xSiJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxcV4gAKCRCPgPtYfRL+ TsYJB/490PmEUNDdfCPa/U0oeGuPiC0WZHhb2ruslGOsikUQDO9NGkg+Q/fG+kskINCGX/ROok8 Xo2btlqxFxUkwwBu2s5zxLC6j+i5bf3f0FlzI/hv4N9RkqYn+POj5orz+qXbHGkCM8vTWF6EWu4 w++3aSyXN/fuRw5U3O3JxeeTyrD2PfT4mr2Zzhs16Yd+zz1MblV0p5AmYc5gBXrVIbTFz3FFM1+ e7Mb/1/8bHEI/IMVr7m1F0kDnK3piMR7vTNStRI++5353hbGZ4PlrL3UvdPu/snHVBRNB+dd743 u86kxwWWb1SAeZN21eKRL4bvM6PI7JG2kCd6O8VhtIlGZzep
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From the various *_device_id the consumers of <asm/vio.h> only need
vio_device_id:

	$ git grep -ohE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" $(git grep -l asm/vio.h) arch/*/include/asm/vio.h | sort -u
	vio_device_id

So the include of <linux/mod_devicetable.h> can get replaced by
<linux/device-id/vio.h>.

This change brings us one step closer to the goal of removing
<linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
Hello,

this patch can be split per arch without issues. Just tell me if this is
desired then I can send a v2 containing two patches.

Best regards
Uwe

 arch/powerpc/include/asm/vio.h | 2 +-
 arch/sparc/include/asm/vio.h   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/include/asm/vio.h b/arch/powerpc/include/asm/vio.h
index 7c444150c5ad..0813ad777134 100644
--- a/arch/powerpc/include/asm/vio.h
+++ b/arch/powerpc/include/asm/vio.h
@@ -14,7 +14,7 @@
 #include <linux/errno.h>
 #include <linux/device.h>
 #include <linux/dma-mapping.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/vio.h>
 #include <linux/scatterlist.h>
 
 #include <asm/hvcall.h>
diff --git a/arch/sparc/include/asm/vio.h b/arch/sparc/include/asm/vio.h
index 0ca8c3463166..b837704cfc2c 100644
--- a/arch/sparc/include/asm/vio.h
+++ b/arch/sparc/include/asm/vio.h
@@ -4,7 +4,7 @@
 
 #include <linux/kernel.h>
 #include <linux/device.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/vio.h>
 #include <linux/timer.h>
 #include <linux/spinlock.h>
 #include <linux/completion.h>

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.0.rc1


