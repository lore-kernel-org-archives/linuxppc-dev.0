Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC971606A31C
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 13:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGqYj2/D
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdPcR2zDvz2xlh;
	Tue, 01 Dec 2026 00:14:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796044455;
	cv=none; b=N/1Qh150d8vV+KZbG++y4c7CEHVisxNR9aHMw8M5Moz0Zan0MWy1xRgHW3cCdjqsbqQcWanIqx2Y9+1HiY+ERHvwi2C/37qCY/xrWxkicv2HMyYVC5M/wSKjJhtihO2SfBCpTMJv9sqiG4UYl5GWkNtbKiDRVIBYkeCQsO96cuUEw2OPTc1fz6hqrguF30/nj99XBqQC8kCRMLlnH0nlA52SP9lud9G5U50sQkS2TeWA6f974ZYbrU6FlIF7h1NogMFMGZZTX5Pof5TGhO1DguMli8kc5l/Pdj2+LpUmnxL4Seh7nOyamQXHyIP1htAXmfLduMEMZzxIv+pMfEG6jw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796044455; c=relaxed/relaxed;
	bh=c0qePBNLIjqYYxTtxYUK6Kb8NrFRibngjjLrtD9I2j8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FQSOc1JLvWDxQmQb4Vx7ZAC+1pdkj6kAFwJYvq55uy7u3uOZn/YNilY0YF5NEBqi56NFY+Ge6dsUeWv3tAWftedgiu4+dC3QLPD0dM46ByND2DxW3XTnS8QZ+95mxVEXe+T33zJY79yHsIIoGLA7dwGYD+Xj6kquleWPRmfB4EEQ4/HfAiQJX3X+KkxDCrStYXp3Xky0Qpxz4BKMEKrGEukFwwJLaxH7Yh564luPCqqqp6nJ9SKj4FtFDJJYFYYGHn8u1g5/DuQ75GBVHqQP44dsUNyT1VHymR3Z/avz4A+T3XkBzdk6uSnHkhGz0sCVY6ZqCkLaZ916AkDv1O7g8Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGqYj2/D; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGqYj2/D;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com [IPv6:2607:f8b0:4864:20::132f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdPcP5HDjz2xL5
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 00:14:12 +1100 (AEDT)
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso9540776eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 05:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044450; x=1796649250; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0qePBNLIjqYYxTtxYUK6Kb8NrFRibngjjLrtD9I2j8=;
        b=RGqYj2/DP8mjOY3rCdzLmN08qX471NpOyyIJTTt/DScvtOV8PaTu7WaM1D3VN9AuEG
         4LFyOUcRvyB461ioMe6AwsvVfCsQsNkW+JVHxn48dzgkW2X/+VvZvzG5hLugvRbaXCK0
         zO+joyNkvYKEJEjzWm5SmF5bbrlSFfR6GnVmt+dh5I46j6NiQ14U6HtOfHcNAio4s0mH
         qaDJZjteqzWCknuztg+aMwl4Y3BsyGzHsH16Xseu/u+rjT42hqUqbNOTTQqJ6rcxv0Jl
         So9AxdBdM0OtsYKptsCpiMINh0UIEmWH/SU1qU1jM5WGnoSYi+/YX+uiw0sDx5LVaiFE
         AClA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044450; x=1796649250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0qePBNLIjqYYxTtxYUK6Kb8NrFRibngjjLrtD9I2j8=;
        b=cyVP6nTcntRHi40yxg9INHPxMemNI7Ruo9JgsO9pKSOcmEagFZF0Klz7SoDxMR727r
         ZI+1M4MAt1dRWXY8IBJmLlXzhShoNlHUqUndp6dNuRh5G2ImKkvfWJSAr8DwB8zLt/VO
         hbmLZuSyw9JbYXkpzYnCXhrlhmuo7WdpmW4yvHgYGx9rLQ22yblsAQ4z/otHQXP/gD+i
         Glw9MAlQDX6s0354fhcIYdAh2slWYy3XnAEzkkBZWsUoRyFurCn+ftwxjmgtwOcFIO0+
         bK2cLRF5DKbz0OuobI5IVPQlzIQjwXztcPJPji07ssk9+GMNAtp3XKfJL6ysMaP77ZC6
         vOIg==
X-Forwarded-Encrypted: i=1; AL+hErGW3oj5UFAu0XWoliaTEs15ffIh7Y7f3N6tYjhaJSjrTgQmBGPpulX52e54VI+W+EDzgMmFKm6auHrexmk=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9u420QWyv/XwDQhGWUPNtVbxoZL/+Y7xDzU3wjyVnEurZ0DE4H
	paWd1mVgFUWE7CASPmpkAOtVXhwAM59rebO0MpbueVMpby6BSfXINxZr
X-Gm-Gg: AZFdTZfZAe+cHnestYD9hziio9CD3YZ2YqLhUYjGNNky4a3Y1RlSld0OE+4lZrkZe+2
	MLPdQk0WNlHnCCVxjrzcG0Ziu3Rq+mUhGS0nr4nxwP+IbFjhht7LoZE1kUhAZJjcpzrMFJqW0uK
	PZoUPXFK1aBNc3Tl0qumAS2zNv7oCpOlVQQm4ARP3TmrxlCUvKACr4bzoJ6liTjfYpruHmtcUV9
	7J808Y3pxR3jkfP2eQy9CENZBLRN4dbxPkfE+zlZZCjULi75uPo6byylagp5Elf3QqnhLektzia
	PCn1JtQ7ZysXGCDwJnHNBZFlRfXpLjKfGHTqIivip9KhgIkDE915rw/Pqdn8rJrTp2E8YZ6vnJ9
	3p5+Wulyr1+UYr5Bqymf0SbnHjjNw3rvhF0UWjFMVSl0P1DNs+L4jnAzSORflr36lvZCN4T4geo
	40Ms+YSHA/TLmsldNopsru9Q2CDPMq/nl94J6cJ6KBpg5029YnJtyiC6UKjThYuZLTtzSE6gP6x
	SH0kirm7EqjYk24dXqau3om368mkm6gvEDbpVfOOqbF6MOXzmDqOTxM0HHdUd8Mbgh9y8t5bVRt
	Tn0DIHYaSEXt5Qu6JdvPzF88O/VbaiRXv8RSyuEi5rLQR+QbAw==
X-Received: by 2002:a05:693c:69dc:b0:386:aff0:6109 with SMTP id 5a478bee46e88-386aff061f8mr24543343eec.2.1796044450419;
        Mon, 30 Nov 2026 05:14:10 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm60566268eec.17.2026.11.30.05.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:14:10 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	johannes@sipsolutions.net,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v2] ALSA: aoa: Fix GPIO notification IRQ cleanup
Date: Mon, 30 Nov 2026 13:13:10 +0000
Message-ID: <20261130131310.3114-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
References: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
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

Fixes: f3d9478b2ce4 ("[ALSA] snd-aoa: add snd-aoa")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes trailer.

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


