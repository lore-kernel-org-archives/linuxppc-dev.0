Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E205606A68D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 13:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0HtuFQO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdPN01G7yz2xL5;
	Tue, 01 Dec 2026 00:03:28 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796043808;
	cv=none; b=JSmW0KkPux1YmyV8+GN8s9wtHd3FpbOOguh+Ga4MFYfyNPRHfFQKiK97S6OPred2b8UiMvXINQVsyrdjTvKpXjXS7uBUWtVp0M/KzoPlcNwZl1W8uDuMrVqYW+jCzo4VCSIiG1MYy2s3wPA/s19c5P+kGLB5QuW4OLVvut/fxDDp7T9mKRifioXfFSe13RgvUeRWGB1JDH1ZuUIdYf+Rl9Pw5qYaRFZukc6qdwblomvIwQZXVGAOzV5+e5hzYzUviLfKmYWVah94Ca2g7O+usf3zr59mc2aEVl47ZwdLOeI7rzpcRtF51Wj2ODSRuHge7mf9fGYfW4z66CVvmZcjuw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796043808; c=relaxed/relaxed;
	bh=NRkgH8tkFbijtI5yki2QT7boZO0wIaJoBMTnQ8LQg10=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=kCanX8XzV3Zm+9X5TCIEJ1a9lrfPGsTF9l/u5fvP3I4gwTrColBodSPlJ+tTmy1/0fnvmxl53jKxLlSWkr0kJNIToRr/W6CcGbIyxK8TFu4YUcdz40UU+TjY+RWtomWwc/IJ9BNC4Kggdi4tvML5eig393upzD62T50GZVDCr9R7JVdLAmTt2UjeTG5zX3D15sHsSYraG4xwPeB2jU+OIl5BZAplP/Vv1kYfElFD+W7/YPKjVUB40CIEcq3jQwKHOgIY7CB6Pj2AvvlieKDQS32ABg8FiyxWYow0O5iS8G4L7hcOFxKLI8pEo4Usd+O54dWiVOy3PfnvsjdRX1ycRw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0HtuFQO; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0HtuFQO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com [IPv6:2607:f8b0:4864:20::1331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdPMy4MSsz2x9N
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 00:03:25 +1100 (AEDT)
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-386c71feeeaso7397509eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 05:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796043803; x=1796648603; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRkgH8tkFbijtI5yki2QT7boZO0wIaJoBMTnQ8LQg10=;
        b=I0HtuFQOHNJU74XURC/XRKyJ42EoyigutKFWCg+fBIyn3Wls8whfbeJ8TeWP0Bg1PN
         TVrB/zFcTsiFgMN1wseVIWhLgM80PM5FjpXy9K1Qf/k3XtUnzMj1mp+e2bHMHlAcy1U+
         gUfDq4NvryxQyIg+8A4BPqvLNTsjzO0HCblig0+/T8wT+UaepwLQTxZHtIjCKnJ9Xh6r
         wmCSw7uW5sP0iEgayIsqDrqIfS2/VRtRIdrSK9cA1SidYYr35r4ywvVeV6Hpvkba/8dp
         89EKT8nec3KQbkvCv5H2/Kl2804iuq42UjSM3a9VHWPQvB1xLFY75UKGGD1Nk0+Z7c8A
         4ddA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043803; x=1796648603;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRkgH8tkFbijtI5yki2QT7boZO0wIaJoBMTnQ8LQg10=;
        b=rm69bLIbruKq3B3+2d9NDzZhTPdO1Wr7bNyfd36whq5vvatIO4jRhCGZRIrQNo51Dq
         RTwwTGxj18u6OfWsfDJNLw/9z2gx0Udeb3+PpA90emdP3Cjt1YYr/624pKiWwcuzwJlL
         fMvXeuqNpkEcsHm2srShSETXOe4DpeD9ys/EM1uij59y47gvs+d7k+HYLT3+bgYP5pyg
         s1T+byMSy4fU8POMtnb6VPRKlYyCHRH+VE1aXZ7SK2nJ5d1fLYYW2TfqBK4T6M02yt2n
         Z2zflxs39zQohrajhpWd/Sx470Kc+fG3m+xWABqEyPsy8FpCWgH1MQeF/cEbH7ta3idz
         j8mA==
X-Forwarded-Encrypted: i=1; AL+hErHOA/6RDXa/lMydZldVNLPsCzgcqneF+sukm5CSaEP29DYllTu0bOiFuomIg7nQSWNz3fn0bjpb8ZP/QoE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/Gl7EZD0WiKkatIvj+b0ONFeF7PYgj0n1NS/ycY6huUnFZYZQ+
	Sz4ZBckugSSYfMMR9BoApGC0SQshVsx2nGrIshVH6FEWzmI1+AJBh0fi
X-Gm-Gg: AZFdTZcKratq+Vf0WXx2Np/ABZeF7AtyqsqsnUDdmFf4AWjkz2vvSn3QdR5C4QoZaFm
	Gzd2SHaxiTIVr84u9GX6OOETJXhoeSnBZgGrQkLUUR2TOCncBUNNjWbDANUrBPkAcb1NytlB2Ai
	zRSUtznmGmdQU2taZxeYI9NEqjLZcS+A85g0nGY4njoieJ677SsnlAFoN3quZxoCVWVX0AATfQm
	94mPhQDW0zSRrWgJD28T1GihlqD1+m/1tbXqaAg0VwrxCjxKgttc1/vTZx4DCjWRJu9NsWsA64a
	tcMouhIleoI+QedeU5S+kHq86pYjVr08sdPY2sJ4E0I3qyZ8PGeWIfdQUkuRORMzPPKkRu2lI8c
	tsQ3jDJ6UprEnTITn0nHmki7xxPeogHvNipDIGA7Qx7UaX5CqJrY5Mv96+1BHl8C3firL2uJ3d3
	GpISMqy3IE2snvGklZGsBJqOV2qZ+yS2Ya07YDF8noowss9Z/MhT0JDfEwsGcgg1fonBN9DMs32
	QFCyyoA4w2M8qQ7+mqted4DRvt4etE6jYrhXfFfwTJTHil3aMOP1lsFykzkw6t9jj8NzI5iiIAy
	mpmQwf0OALRFa3rBeTSdXhaPDtger8Kv0XQPwc4FH4piQ2COatHQ+Y1weGjn+YnzqNDKAPk=
X-Received: by 2002:a05:7300:ce8f:b0:369:f035:661 with SMTP id 5a478bee46e88-38570450918mr26727862eec.15.1796043802805;
        Mon, 30 Nov 2026 05:03:22 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm64236215eec.0.2026.11.30.05.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:03:21 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: johannes@sipsolutions.net,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: aoa: Fix GPIO notification IRQ cleanup
Date: Mon, 30 Nov 2026 13:02:32 +0000
Message-ID: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The feature GPIO implementation checks gpio_private when
cleaning up the line-in and line-out notification IRQs.

However, ftr_set_notify() registers these IRQs using request_irq()
and tracks the registered callbacks through the notify field.

Check notify consistently for all notification IRQs so that
registered line-in and line-out IRQs are released during teardown.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/aoa/core/gpio-feature.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/aoa/core/gpio-feature.c b/sound/aoa/core/gpio-feature.c
index 19ed0e6907da..2549b660caa4 100644
--- a/sound/aoa/core/gpio-feature.c
+++ b/sound/aoa/core/gpio-feature.c
@@ -285,9 +285,9 @@ static void ftr_gpio_exit(struct gpio_runtime *rt)
 	rt->implementation_private = 0;
 	if (rt->headphone_notify.notify)
 		free_irq(headphone_detect_irq, &rt->headphone_notify);
-	if (rt->line_in_notify.gpio_private)
+	if (rt->line_in_notify.notify)
 		free_irq(linein_detect_irq, &rt->line_in_notify);
-	if (rt->line_out_notify.gpio_private)
+	if (rt->line_out_notify.notify)
 		free_irq(lineout_detect_irq, &rt->line_out_notify);
 	cancel_delayed_work_sync(&rt->headphone_notify.work);
 	cancel_delayed_work_sync(&rt->line_in_notify.work);
-- 
2.55.0


