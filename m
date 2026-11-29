Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15610606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 11:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ay5Q9HCP
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jclGR5lkqz2yLF;
	Sun, 29 Nov 2026 22:26:23 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::133"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795946669;
	cv=none; b=EkG8o2vvh6T3uNOFWvW7dLnf9cRzMLX2WFPDSxWGskeEHRFema0/sSzyMxOxtzkJPltNvD7PZtYrbSFREjX2idkjrBctT+bH81c11aU/pS6TFS6/Y4aWH+mBJjIiV2RL+9dUpzLnbrBPMjzdD/n5CeuTSTXGiyU8U6HNpuEwPlHREC/8aHZLglB6frXU5JpiTNHXccWCbMdkaYAGK9GN4lXAwPPP419VXpv9QfrVdWNkqsbmKKzmmKxF1pQKVs1H9RqK9FGKmL0oAOHtKVe29puPThruNLT9FekwaqpIZK0dRrTUjftx/QlqnNV3UeV+mclSpXcUxE03PR8q4FY1qA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795946669; c=relaxed/relaxed;
	bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=F8GFFroCDeAybyEBTHfLJ28Z+zWz6DwHWhyXwAQh5dretTGDi45M7cqqhmrfpC9I40f9sTl6EwhsbJpT7TxxOh8uuvTCFUv12YsZIooswnz7EBhNl0hbNKXEGAkU3n/PhMeX4wv9ZeGtggXYxc2eZSi+MkEnSj9Tv9qJRYPzr0dYvKkx+ghSxQnxQboGjHeCrA2WzIYyN51u9yOa8sam7ZWAcpC9Xst92A0wegur7J6Ukkn3WZGrvGc2BjV+cw3CoWqubcX4IkDP0o89xrJcD858cAsJ2aKYyoBXkYOzq3YVk5Hudq/hWxe6+gdBrz9ihS014xTA1hAI3xPQZ/csgw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ay5Q9HCP; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::133; helo=mail-lf1-x133.google.com; envelope-from=naranjo.manuel@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ay5Q9HCP;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::133; helo=mail-lf1-x133.google.com; envelope-from=naranjo.manuel@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lf1-x133.google.com (mail-lf1-x133.google.com [IPv6:2a00:1450:4864:20::133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcjRx0hgvz2xKx
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 21:04:28 +1100 (AEDT)
Received: by mail-lf1-x133.google.com with SMTP id 2adb3069b0e04-5be4fea434bso8992941e87.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 02:04:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946665; x=1796551465; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=ay5Q9HCPfu9TvfuSDoFTu9JKXgY+3DnSBH1Ao56oFyMxINEAjDvMp7N6pyHmdcJTQs
         L9jHsCvDQ9EhULYBxry2ZJtv+GWBVoLeslu7bN9W+tcJV5y+9bcwIVnKxEzHTAZeHZV6
         VUJaQ9L9FvSBpIFbmVrMM+TVySsmwdj0YSMUIbiDygFEKKOXSuuosLArEpo8LNG7/57b
         eSj+J9L1S9Ovjv2Oj9VDbpgSHuO94iVJuALjdahlO1ttqzrvQAks1bpFjjMyM4AwCTWL
         Vjug85cAL+xl9bFNfcxvMW7bo21V+Ajs0O6Rr7zQ1dE+QwM0mXrpzmYgjsR7Wb9iPxMa
         DITw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946665; x=1796551465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUEQsLaDCSO9NGEzFn4iLpOZ9sR7YDdVDmL/qt+AJkY=;
        b=bO837fLY0dUdoo/cqOB42o7UWONrRbGWBomavHkLBTXPnXdc4KbJRTiybmHTa9pG6R
         nyEma5sn/ScrnA41KnXI4/SJWCQ1l9HnsSnYOVsZw/df0xYM69pBZ6Xf8pwqBr8sN/Fq
         ejGh60SKAN1GLmjOt5ErvuhJAe2bMWipeNDv4/9ra53lJKtvMGHUSHLttKSdWTmg7ZyM
         Y3Ks7V3aBe85uXUmz/vSC9XCF8XNE5AckIP5Mnbd1/nxoN+Uvq/MLedrrsap8fsmkCUi
         Q4IdjkGjiGlXXEhA/fIAkF4yDvAmP6TLZ4vNxspnckPpotUxo3qKC2olBk/ESIAtNm7V
         PagA==
X-Forwarded-Encrypted: i=1; AL+hErFdTq23GHrPD9DYbSi83i+nN4B3XsaZ8mlZrkb2uUtotm7T7QUVHYtmPb5Q/UgKmI3uP83WsZdYrfRh0B0=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+UCgV0D0+pfZjoR9tLuMBm7aE1ed6/Aqmkew3FNi91B+0+eBXX
	552G6Ect5cLJXk8HswUU5FXdONVbadkEuKg4lpwp/bNuPwIElE3q0VXl
X-Gm-Gg: AZFdTZflVIfo/9U1y7o0F7ulGKgDmBRlQ5VEJYM/8JiasXmzDzjntAldNU1lNkktQhi
	ZW39PweeWYKO++3NeBQQCo4jMd8xciOgovgwWaPpae5KGp83krVKlHU4QoUkS2wo51relZ2b1O5
	UVJUwKFWw6z0TmSOZcKopYus+PLeeIoOdYy/gmQFPGjorCytkiqBACfwxKdJttJUeKkaWS4DU86
	PUTaP+x7m8T3qsfU7HywNabXsVG6vJ1NB3NvGTxfqnyl3mdeYcMV2NMQi47XuHKYEIUXX86f1Sa
	DlNHR8uemmHfBzalsD8ggDku2vsEj9zVLZRbWFQykSk3EDQ60Gp/pTUaPjwN5AQRE+nygDBfSRt
	s2ZIzZpMO2jJofH0/EKjB6IKalfCIpPH/89KfBAnVNPNDLG+6KOeJEwbK4fZWkIXe2gKKYOJZKX
	F5SgerWRxEnCOaYm198Xu+Drv8X6YhevGcfNNy9MHssReNohotyBhoXHoZK0mvSEBnsFJdQgEMw
	E9sBzuBMsVbG53nA1xrFSIi60D52J4yaCmu5UVNUOsSQ11YTrGeWSr6ZuRFWj6YQP5ropS0dLKq
	9yjqQ/1GoO0lSAC5po+8vXK9V9BXLyk+wIcGxx6HTLuPDn4ArX8AhapEJhbka4eK1B3BV42QhJg
	4JdNqeOK6i0P9mkA6EC/iRM4HBlFQ8L3u96LoVGFmr8uBWqI=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4b7a:958a with SMTP id 2adb3069b0e04-5c1bc838c7emr7434371e87.7.1795946665469;
        Sun, 29 Nov 2026 02:04:25 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:23 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 2/2] HID: quirks: remove AIRcable ignore entry
Date: Sun, 29 Nov 2026 11:03:53 +0100
Message-ID: <20261129100353.3055950-3-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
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

With the aircable USB serial driver removed, the corresponding AIRcable
USB Bluetooth dongle entry in hid_ignore_list and its USB IDs in hid-ids.h
are no longer needed. Remove them.

Signed-off-by: Manuel Naranjo <naranjo.manuel@gmail.com>
---
 drivers/hid/hid-ids.h    | 3 ---
 drivers/hid/hid-quirks.c | 1 -
 2 files changed, 4 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 91319aa65..3892dbd3b 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -63,9 +63,6 @@
 #define USB_DEVICE_ID_AIPTEK_23		0x0023
 #define USB_DEVICE_ID_AIPTEK_24		0x0024
 
-#define USB_VENDOR_ID_AIRCABLE		0x16CA
-#define USB_DEVICE_ID_AIRCABLE1		0x1502
-
 #define USB_VENDOR_ID_AIREN		0x1a2c
 #define USB_DEVICE_ID_AIREN_SLIMPLUS	0x0002
 
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index 793db001a..723bbdb37 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -832,7 +832,6 @@ static const struct hid_device_id hid_ignore_list[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_22) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_23) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_AIPTEK, USB_DEVICE_ID_AIPTEK_24) },
-	{ HID_USB_DEVICE(USB_VENDOR_ID_AIRCABLE, USB_DEVICE_ID_AIRCABLE1) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ALCOR, USB_DEVICE_ID_ALCOR_USBRS232) },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM)},
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK, USB_DEVICE_ID_ASUSTEK_LCM2)},
-- 
2.53.0


