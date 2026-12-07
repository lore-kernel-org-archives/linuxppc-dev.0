Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555E4606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 17:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ndt0Av8Q
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpry6xgkz2y2T;
	Tue, 08 Dec 2026 04:25:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664322;
	cv=none; b=jarltNe1SAL6cRl8nSM/5Pu3tW6cC7dDeBONz1Qo1MNVR/LgmQ/vN8kg7hW4xfSJDlA4C/OLwZSRjrY4LtjRMI++PpGm9uIaTN6jSgN66Bj7CygVFS0H7jQ6/vrdBOw18yEbYf4pUfq0b6hNDgpTaEGvA7bwk3/Ky+T6XDLxLGmhzgrMFxCqqjN9WV0I+McfHfAeMxaXqWhmJ6v4WxBtInPdWPx5xfJte8qzoA95IuDfaeOuSNV+Z1ecQoSihn4hAKyLL47z1zqaYnZz0keWIXzkbjmAjd0oWc6GiYqXiuH58bWbTM5zTszl4y8DYZvt0wfmRx3sphZU20GCxNXpLw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664322; c=relaxed/relaxed;
	bh=3z44v+NkQQXWqyWTeuk2tYOJ5XGKIt/HpN33Y0cUAoE=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type; b=aKEc8sBXbULKJcs0RcAfvAbYscAwe6Dc434kG0NzFw0VswWn2ugbDYJFy9Wz3JmWYDxqiu2qTVvHowBDx1Ay5/rv8zCrYfxCG1yk0nvhA6zP7UCeECA/mzOYspRjk8o/YPicE9QN2ynzlQZBK8RX6rouu4VBzanSwQrE1+TlVT9qCBF3ru2bwf8oQSJwfajloFisWvvaMsb5OzLqUOlC91jNee2H2Fc29x+NVh3TA9LM4n5K/NazicP1GORH/1XsJm4yLWxGKMPlJDGlWEFGAJxF2DNYizv2ej1kaKXvAJwfvlVSYIUNlIvdIkF2jHIdgNmMKYSO7c5cZ1//cav3Bw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ndt0Av8Q; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ndt0Av8Q;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=ukleinek@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com [IPv6:2a00:1450:4864:20::32d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjprv2STLz2xSS
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 04:25:17 +1100 (AEDT)
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so621515e9.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 09:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796664313; x=1797269113; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3z44v+NkQQXWqyWTeuk2tYOJ5XGKIt/HpN33Y0cUAoE=;
        b=ndt0Av8QZGSCZxDz35GviglgxM9AlgKbsoXbPfxZkNXgkwYVU/6bWq/H0mNowlKRCo
         0m/WQOEM3e5A3tdYVQRA0F6X7Z49W2FtgFOcco1A0auPP8/xRzvgKKo8Vp961uCQFOt/
         W6/p7EsnOU0zZ1xzjq/KYeqgp3cGjOH50aB5H1Ih9G5MsIKAwEfPc5hmMkNiWFpFoarm
         piGpQZGZl4HKNFHSEbN+qCKbUe8gLXIT4rh8G6yBOdydWbdYVvysvezXYrF9hDoD9QPO
         9YwnkOZnco2TCOCLVY8uHy6GFIAw8pGyHxOxK+jXsebfR0uJgr3LMotirKniaWNFw+5G
         LQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664313; x=1797269113;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3z44v+NkQQXWqyWTeuk2tYOJ5XGKIt/HpN33Y0cUAoE=;
        b=uwQceAlTlzzeaiyUBzNiPXZ1VJ2K9sS+YnMTJ/6ddAaxtOR+MiYbLWo7q4BIq73HO7
         rVDVHMcfCZgS6I9oOaRwUj03LSbR/QQMiFKjfjP9S975yLmC3Z15ebmRE0KmVcLXUEwX
         5z3FsNPjAVTJRXO2bBmqI6IOjglP8Snp2z/g1WebH+VTLmTHhRvyF8k2FXEKYml4fMaA
         dIRQosPZOICNXzZylFUGBU9AtO43LjZkGHdQWLs8NipjOLqjEw7j+raPh7dZO8RjivhR
         1TvWMom6qac656YBp0/30yDb4QaggXaMeLgKToZX99ilOaTZQynWmNTTGN/2p2xmU5qC
         y2+A==
X-Forwarded-Encrypted: i=1; AL+hErFH+zVFCGP1uDhsNJs7hWlLJMD/yI2itaiD5/ot/Viy45isQ0BoM4kqhoh4Uyt5zHlIOS0PfNg2HcAmf/w=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8+ogJseJ35j/FJ/ujzhrZgs2p06nTlLFGPJYIKgGffrrwmFfww
	JCtB20WrZj/jxrgNLJZ15wSXFqeADfqRwLQSZ/WYZVwhobdEN/QzXjTNfxWgVvMNM2A=
X-Gm-Gg: AZFdTZfvzA6WQJ4HVengnKIbqRtaa11Kce6I0r9bfozFyiTriQ9m2BhzPI2v8RiyEM8
	cDy5cHMnwP8CHRw5QZ4dkMPio1fhZ62sLE4DDu4awV+/sIb0/Sp5pfzU1sI+CiRRqr4rEOzpfJT
	mHYPwZ1lJxMbWPck43avdyX0mOmQkhLMMj7tLpRltRh30yFTgX8uu0n5McxvUX5OuXvx0hboOO8
	t3BXvD1SQNs3w+iE5FXmcd0BlPIdmfK6OO3JrvQcoww1WOsMbtasB7NB8VvsiWiFfmvlu/mAH+S
	fuKQSuFONTV7WYbjBokWx3qTyi1qsgQKzAMtPR1njhl+14awRPdObPbYj+VyMo3qqVo/OHsEkYs
	19hmEnUmJnKC2m+mhan9/5yDnXBU2gThokapJcWzZ5S+w+r2BDHPVOa16OxkNUvIUsG4avXjB1n
	bMkT4wfj/SgeAXhvQwVceIjJZ61aZ9JZC7RyvpIcSdG8tOzDIvM/XzYvnnTXvb0UMwlmEPwn1S3
	mn1x9VaBpV4b2/6JJPCYYvjKV0SijWUAaw8+wIuJuhItdXw+Q1Gys6AQL4RxvkaRCV+dUlskPwD
	wGZgtdTU1ZXiGUTzZrTUxPL38QTpeXxbm40Wmczv0WOYHbUyTTrI7Vkzu9yeDiaQw9MGyeeSD8s
	5
X-Received: by 2002:a05:600c:8b56:b0:4bb:6a78:7c42 with SMTP id 5b1f17b1804b1-4bc06ba0276mr4110815e9.1.1796664313361;
        Mon, 07 Dec 2026 09:25:13 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06ba19desm2907715e9.3.2026.12.07.09.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:25:12 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH] powerpc: ibmebus: Don't include <linux/mod_devicetable.h>
Date: Mon,  7 Dec 2026 18:25:01 +0100
Message-ID: <20261207172501.1058112-2-u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2021; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=f4ti8F58g14cuRTwsE8lOFT3+YuA6hiiLGAKNUmm89k=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrFuvtlJxJ4tjExWAJ9gXHbtKlxOaHudLrkEY1J 1uOn9dFB9aJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxbr7QAKCRCPgPtYfRL+ TpbyB/43toj2RmcebycZy3RPyXybRxh+wWGaoSQhKRw2MQDDfRYpgzmwP37e031W/aoOnPJA5Ab xyd6TyqZQDQWklEwCBu8FOqQdGa1Hkgd2UuAGuuFeoZX2b3Lh85M0pO2zM+ZgQkA+xWwgba7zgm tM2xAvbsgXKs1wmVoOuziAFTUXC2nA+a9tNr6RK89Hj+Jw4HZ+k3mgqgD9EEGWOH+pI/SZbTJ9n DCtLURI6ot9oRC8fea3v/XpIZZaCLXkkOaXhfpBS2t0zw3Hw7cJfULiEtXQjuppFI/gJVfxzuhf 6TFi0Vy8hM1gcAUPXmWU3oxSBiaC1eVxvOkR3elOfYhIvvSx
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

<asm/ibmebus.h> has only a single consumer and among the various
*_device_id only of_device_id is used:

	$ git grep -Eo "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxil=
iary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_i=
d|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_=
device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_=
device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_=
id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device=
_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf=
_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_de=
vice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_d=
evice_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_servi=
ce_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vch=
iq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_=
id|zorro_device_id|cpu_feature)\>" arch/powerpc/platforms/pseries/ibmebus.c=
 arch/powerpc/include/asm/ibmebus.h | sort -u
	arch/powerpc/platforms/pseries/ibmebus.c:of_device_id

of_device_id is already provided by <linux/device.h>, so the include of
<linux/mod_devicetable.h> can just be dropped.

This changes brins us one step closer to the goal of removing
<linux/mod_devicetable.h>.

Signed-off-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
---
 arch/powerpc/include/asm/ibmebus.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/powerpc/include/asm/ibmebus.h b/arch/powerpc/include/asm/=
ibmebus.h
index 46fe406f461c..10711a63722d 100644
--- a/arch/powerpc/include/asm/ibmebus.h
+++ b/arch/powerpc/include/asm/ibmebus.h
@@ -42,7 +42,6 @@
=20
 #include <linux/device.h>
 #include <linux/interrupt.h>
-#include <linux/mod_devicetable.h>
 #include <linux/of_device.h>
 #include <linux/of_platform.h>
=20

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
--=20
2.56.0.rc1


