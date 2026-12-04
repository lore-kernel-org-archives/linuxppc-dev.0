Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A41606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 10:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mULW+9iR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgnrx6hx5z2yLH;
	Fri, 04 Dec 2026 21:33:21 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796350841;
	cv=none; b=YCzCL6ozjDCQQ180H+C5kIWoHz9Nxxtj+wPYe7O7DH4EzJkuTAwY8rnpzO53AM5FZ4BTLGoM7uRTYPJNcmZaVyd0OZz12a6ERmexARqYmrATg57Wt3qgqhVWxaxctpxjqea+a3xkMTWh8cJPxjsRlECzuMN7RzXXXQY7XDhjtQVmUZGjSpt3DgH2e0ZUrbhMWahFcWKksHWLzu7BA5NDbfp8ZplcKYpa0XTOOvd305YmVeF2YQXUPXlL6dR2dxzcGa0iIfaV54chMDJGHb/fyDcZ8RGgJC5C0C+348vPUSg64jGpUDjAoWiPGoqo5FGRou3P9uAqjt3N+WN2lO1N3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796350841; c=relaxed/relaxed;
	bh=diB3cv0WDW58jvXro/Wlz4bHODebUFaNdDVCvt8Wwkc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=DSlt4zz53W3ezaXQcqCqpvegCfWSGYgQ8RM3SIz37G8Jk6Hc7vnX4VnsjNA9mPVj8uUEjU6jCYkK5HdwrZFQorprw+gEeF2HbNSafCFM0qhLVP9JrX9p9Tj6UvB+rM2wfuN0b6OBrHI1jGGDbYKohyLTcsBj/h98hU21/58MWIcmdxpOFQnhg3X/f5ozT4qRC5UjWf6NNigofRq9dX0w/0XXdTb1sOubBdEEMmrHsDk6xp3GhsyW/uyY0Q+Rm1UUGRABRYlIw9KFlZpzbLWuL/OgMZVkP8KpxJirpWnObUAP6TX9S2ydPr3wDxc6LB4Vn2ie2LwKGjX2obosyCRHBw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com; dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mULW+9iR; dkim-atps=neutral; spf=pass (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org) smtp.mailfrom=163.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mULW+9iR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=163.com (client-ip=117.135.210.2; helo=m16.mail.163.com; envelope-from=hppiscas@163.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 250 seconds by postgrey-1.37 at boromir; Fri, 04 Dec 2026 13:20:38 AEDT
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgZwQ3GWnz2xmV
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 13:20:35 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=di
	B3cv0WDW58jvXro/Wlz4bHODebUFaNdDVCvt8Wwkc=; b=mULW+9iRkn1HphXKD1
	y311i+VgayG+35fqrm0Vgj7Cp81h+P+Il7Indm2iagXJhsqCHxvE/1WwSzk4uyzI
	UboSZliYSeskGGefnnj/rPo5kVBS2S1zGSX0ICABr9I/IY9QGqPA604NPA6xJt5Q
	bjpEQwng9kZyu4kkVhJ6QOthY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDHdjDbIRJrF+SSJw--.6324S2;
	Fri, 04 Dec 2026 10:13:47 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] hvc_vio: fix CONFIG_HVC_OLD_HVSI ifdef guards
Date: Fri,  4 Dec 2026 10:13:44 +0800
Message-ID: <179635042485.74470.11009210054559560119@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PigvCgDHdjDbIRJrF+SSJw--.6324S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZF1kJF18Jw43Cw4DZF4Utwb_yoW8Cr13pa
	9Yga1Yyr4kGFWUAa47Aa18GFW5CanxAFy2k3y8Za43urn5WryqvFsxKryfAwn5XFZ7Kr1a
	vr1v9w1aka10ywUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Rzep2sSIdy3XgAA3l
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the old HVSI driver is selected, HVC VIO should exclude the
overlapping protocol match and stop after its early console setup. Both
tests currently use HVC_OLD_HVSI without its CONFIG_ prefix.

Use the configured symbol at both sites, without changing the other
terminal protocols.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 4d2bb3f50036 ("powerpc/pseries: Re-implement HVSI as part of hvc_vio")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built hvc_vio.o for pSeries with Clang 18 and W=1 with HVC_OLD_HVSI=y.
The hvc_driver_table initializer no longer included hvterm-protocol
after the change, while hvterm1 remained. No console I/O was performed.

 drivers/tty/hvc/hvc_vio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/hvc/hvc_vio.c b/drivers/tty/hvc/hvc_vio.c
index 14c6a556461769efca84df643897e4e6bec6f626..7b7373eaaa407ad35239c438172b75f3f6de2883 100644
--- a/drivers/tty/hvc/hvc_vio.c
+++ b/drivers/tty/hvc/hvc_vio.c
@@ -42,7 +42,7 @@ static const char hvc_driver_name[] = "hvc_console";
 
 static const struct vio_device_id hvc_driver_table[] = {
 	{"serial", "hvterm1"},
-#ifndef HVC_OLD_HVSI
+#ifndef CONFIG_HVC_OLD_HVSI
 	{"serial", "hvterm-protocol"},
 #endif
 	{ "", "" }
@@ -417,7 +417,7 @@ void __init hvc_vio_init_early(void)
 	udbg_putc = udbg_hvc_putc;
 	udbg_getc = udbg_hvc_getc;
 	udbg_getc_poll = udbg_hvc_getc_poll;
-#ifdef HVC_OLD_HVSI
+#ifdef CONFIG_HVC_OLD_HVSI
 	/* When using the old HVSI driver don't register the HVC
 	 * backend for HVSI, only do udbg
 	 */

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106


