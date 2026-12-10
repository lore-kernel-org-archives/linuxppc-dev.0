Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02ECA606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 19:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9eoApbl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jljS500MQz30Wd;
	Fri, 11 Dec 2026 06:28:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:4860:4864:20::29"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796930932;
	cv=none; b=jhLFQ2qQMO0XBhsJ8/+XgUxefi94RJpoI1OQvhdUcYOTXFYOhiOzA2Y7IDxItTtyIUo/CHd/Sj5sGYIo6fV+TZwnK2i1NRjiGKpTTt4VtmuGUWgT/FgAqe/FZjbN/8H3EBvOU1jEnFQ0D7/1XXI/9LUZ0098Z8DwlPkivhozG0wBydGIQIiE0LLGowCg66NXklsUvNAsiWhwIVC3z8FshuP9JAYZ8z5rdQ/o9//f1AAEvBPwEL6RbBG8vKfUo68BkDGjA9CmLtoccMua1mamrO03dPIDfBnKS8bGoaoOp352D9/MOtm2YTdjVh+489Uwdm2yLLm5THLPWPUOr0FLeA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796930932; c=relaxed/relaxed;
	bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=W68mStEzuVlyREEYP3bv7kI1Cy/7i+SThJdnpmyAKzDY6oq7i9R6ej0TbWEXSK3Q9AtJ8d8fzirM5Bkyn6IK8zutWUMA0Hy9FRsHyLuOrdJ+XH51S3EMScW0dotiqO+KwScMV36z+Cc6oDTMTBgDeeTRj81tI53P933+kyWc9IvsjztnGTLpSR11xKaI8Pb1w7L7zIOXXBb5dv2fZWE21m2PlOhpOVU9yvw8F89ucVk5HBDHSBfhyoofoYumSUYCZEuQszHNFH6qxdUKMAhpqOUYFxV3GFbtEAgU8RTKOLdnq1FGoCAdY4aUTiblmsPQfzlq5KDeJvFfeK2TUD32og==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9eoApbl; dkim-atps=neutral; spf=pass (client-ip=2001:4860:4864:20::29; helo=mail-oa1-x29.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y9eoApbl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2001:4860:4864:20::29; helo=mail-oa1-x29.google.com; envelope-from=james.hilliard1@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-oa1-x29.google.com (mail-oa1-x29.google.com [IPv6:2001:4860:4864:20::29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jljS25gT2z2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 11 Dec 2026 06:28:50 +1100 (AEDT)
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-4b563403c7eso6187fac.1
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 11:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930928; x=1797535728; darn=lists.ozlabs.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=y9eoApblZ3an9Roz1S9za9IWAWsJsang5jArCiE2ByOi3J5+K+2pU6Fl/+RcnRyAOe
         56nNQrhHeZAmlvqcLlBa9Hg/DP5jGtfFNH397SxinopG4PmxHjWGwiRDhZUgQRLWHcNV
         Idz4pUBmU65oWw/3n3d+cgp8yPMBvvbzpNvzTTDVf+uusfjrut9gZUE/pCzI6DqoAnR5
         +6bFC8uymzqcGcecnjHeiITaCGmSSS4hCweaWV9KZLScs6+F84oZpAGjAU06vT7RloSe
         7ab2S/Bjg9qCl3tg86l81nBkp0mlfeLqyaTslUFgmSPNJsn+RG5PYyPR30SujI1u/0Lo
         RWqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930928; x=1797535728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Di3xmp7mCfAAJvzJ9KGTywTwCsybadu3Trw4pkcUc+k=;
        b=0NSoHXKLKCrL7tsaR7byKnAphMt/6Nf+xjUTYs2GAAnDbocB+BTrqoTXcoAOjuitf8
         t8lK5hH6fDAAniJavCJ+w6KsZ5LMcnHJb8CBin59nV7L/AJgIhBBwYRhRDyCt0XUBSBI
         9bfuano9Cz/co8xoj0TQoidiUqbzIo4K7Huo/QXrbaYU37OpuAn+0AxgLUW9KR0zeEaW
         9NpTjrhTpB0/nIIhTijE/gYa3aeHR7tAeIwKyOFzwh2Mj4fKHEHbP9/xu5QIFPH/gcYO
         Mc1opGyiJm5q7/GprK71bLpcQehaJxGtar9UrEMFzxkKb4PXYlWcX+10Gjp4FDndzV3R
         kwWA==
X-Forwarded-Encrypted: i=1; AL+hErE0IqOZ6fzagV6sfZ+Bkd9xNXNpdpqM3fqxC4OdAdkw5oCR2MpwcbCeYEUHrTN8kD0Rf1At1kGteJM9Uic=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8BAHjZz9daQR+IZFXZ/sM+ejy3jKWMn3362U5E/uejcWjSnfsT
	u9yMgG9DMNuGI7w3+xvtMe77D7f9elMqARYYsKAaMMZ2ee90e+sXm/yl
X-Gm-Gg: AZFdTZepoybhvpFSlWBNLErM/s3x03gdb0bJo0+pZGrKDPT+A5tOenU0EXc2wwCrkZn
	TKLaEo8oKqivxm9HWug4kWfCaJSv3l44cjHzws7uicuPkbpiOwDsHlRnF5QSNzGUXC/1aU9CN4d
	OaQDeF4Eu1l6VuOhegsiI0d/mmVjFrMyVa+cR0JKu7BRlTmcvL2tzyLlfQkWL3jlPTgv6R7aL0w
	Nw5t+rP21mJTcj5xN0P58iJSCBa734bJp0YMcJlcIErWXYt5jPM9+3b4ia/+om42RFqTeZ/MX0B
	71nt/0wYYdXNtgEmzysQDglIjF+0I7nPPM/oI3gFa1RFvI6kc+9QTHTX5q5rF4Gpb8xxovrW/1p
	KqqqT0tI0pSGao5sIP7OHSF2I1dl0191AQy57gpdmOlgtionzu2HzQXi/ieU/QJh/+PH0gf6yeL
	Rz6bio1K5VR0FfLOfXYx9ZJzN/cYG0X26WeRLQXNF3nur0Vdz2QbUriZNpHVzWXP6CpSXXOEw0o
	LQNEzKlOuR2E7TeFergGwX3Ay43itjVFCWDZUcxOB3cXUt72sQ3QP9cFePmBYxf5T6igN0qm1xe
	vYpzDEtCRkyiPWU2UfoLkqOEgc1B/LljqthUrwadmFPA/7UkFmdhAED9jqVYcL2aIE0j1/xCgga
	zeEfNC7OCFpJ6TKAvrORrgZEPSSlZmRUerdEFx0kKgB4ScopHpBkmyqAxP33DRAKvrUhxVJAKHL
	4mhnI77H/Kp1JqAVCT6fhaSees5WEA0qs1K+YUa4dwhEpZFMWuNs6pJ2BPqMlgh+scWIJ0AMvfk
	YmTNw==
X-Received: by 2002:a05:6870:2248:b0:4ad:5b29:c628 with SMTP id 586e51a60fabf-4fac396fbfdmr104630fac.23.1796930928467;
        Thu, 10 Dec 2026 11:28:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:34 -0700
Subject: [PATCH v2 4/8] serial: 8250_dw: enable framed transmit on standard
 ports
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-4-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Opt standard DesignWare UARTs into framed transmission when the FIFO
depth is known from firmware or the component parameter register.
Bound PIO prefill to 256 bytes. After autoconfiguration, also limit it
to the active FIFO depth and TX load size.

Leave ports with integration quirks or skipped hardware setup out of
the opt-in.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..79c4cbe264ff 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -765,8 +767,11 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	dw8250_setup_dma_filter(p, data);
 
-	if (!data->skip_autocfg)
+	if (!data->skip_autocfg) {
 		dw8250_setup_port(p);
+		if (!data->pdata || !data->pdata->quirks)
+			p->framed_tx_max = min(p->fifosize, DW_UART_FRAMED_TX_MAX);
+	}
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0


