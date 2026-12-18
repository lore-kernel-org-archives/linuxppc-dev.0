Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2BB606A32D
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 19:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osFb5i8E
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrdfW1Mf7z3bsR;
	Sat, 19 Dec 2026 06:54:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::529" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797615229;
	cv=pass; b=J0KmnaGdqH23cELpyWrmOXKzp8dARpqFtvsHGJnLk85JSf/enR1rwhIYTJDlwVwuOrLCvbLZ6cRgti7xyCst30SBW3PVPH3Vj4M2slqXlfNMmMfGHkspMY2TJMAVNTCipZD/04fm95IbEuf5ze97GcJ/WSLp+MbpcF1MRUPK5aesaiXqygdI4So0mh4amFP8Bdh2BVS+h1NR8ZXCCShSHf6q52F2cIucOiflvjzh1F+Vid5dI1N6jpQNp9M1NQ3xzTD78dNGrFHRwq0EzgHyhvuijReJoQHX5URh701xq9nnQ1cUV9IcjoTpdIEA1C145YUK9JNOEvEyp7ebumYTTg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797615229; c=relaxed/relaxed;
	bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=RCGEeHStMu4nNR/yWQoUGTEN6PnxlEGof2kKJLpE6YOfJ3MtXq7Ms+Gqto+ycVW1yoq16KgqvK/lbhvqlVCuZMT0TaoJVrZzCoXMTsIL0Pk8/0oNDp6pupX6oy1ORwoCWGHMsazyuIO0+xPVyLtWYg25lapqYVZPifN0/sNojQwRKJS9hznT8CMOF9Hk3/p9S3qO8NXSGq9kQQ20ivNbsXoYqvX3dnelG6RhgY58w9AudWELChqnJLDX1/N2R50jIEPBuLX2ZPDgjl6S/G3i39kV9edMBlSHP7XNwV7uzDG7uJVoJ2v5DxZ6Q0BP4bYE1i1hY6267DfTSRecUwStbQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osFb5i8E; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com; envelope-from=sergiydjan@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osFb5i8E;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com; envelope-from=sergiydjan@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com [IPv6:2a00:1450:4864:20::529])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrZWd0TQlz3bX3
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 04:33:48 +1100 (AEDT)
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso2202863a12.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 09:33:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615225; cv=none;
        d=google.com; s=arc-20260327;
        b=D8F3wi5e1X7JqIML8zM5ug8k0AaZeoujumdKtf2188CNSi133FUaH8ZFMA6/I+n30G
         S8UlIdt26MmqX2nNZNxeO6JG6n4uK105PwuXJAegl3tMx/UELbmi/psT3bUcmt2m635q
         VsNKtaDaAVFdHgLILeoysfJPorJoHnvaOnSz3nblbus54LQrNU/j5lXpMu1TIYrR+VnY
         mcA1x7njPPbvONX5qSBzzZs3sMvuD+V/IBNZsjTixhpwZlbedRYSwB+LwqSGyWWXaUVg
         9RQgkiQnHRWT7Jk9uQOhz7Q1KSAGaBTWpc+IIyZLfSe7ysexMQuAJOoHVsMDozvT991e
         9VTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
        fh=LM9ZOXyiXQnrE3PAt3Ezu8W61B74NaI1tPjgxNwfIC8=;
        b=q6/YC8zLWl4tpOw+zeOOtqQ+xg6jx03IbObBrfrEozJhukmEgrh3PlwXcfwqICpgiD
         0HIfNF4lyEmZf10x3Ob4DM/qjfdMfIBUvlXdyB5Wmsus724mlq8Kkih6g5PCWJjad91d
         FQpIxFPLuzUE/mEqJPoTciQT6Nc4c7C0Jdr+ueIrWAU0/fuBOJMtm4F2mFKRG9UjFN1P
         gI5VLE5QnT20ehdXJylDYrdFUKOtryek/LuS+gWo8XyNgRHA4p5W32Zl8mD66HdTyUy4
         nGEwyhOH2C6FfEUTHFgbQpSsKp9mp6T4EyyQvnhNZb5s+9wzBQDmI9i8PI6lrbD6fS6K
         fTeA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615225; x=1798220025; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
        b=osFb5i8EMyToD3fp85N4oVYOK8IYLMnkgaG8SzL3iILz3rIE0okmdTovi8MixMuCPz
         pnSl36O/PY/gt8PWf7K2RBjyuccJGXZg6tMcfdLNMDSW2nLHA8We+hJAFJAVM+txRCE6
         d+zSB73GVddufPvFYMLcO+R5nt/oUYgTzgNWs7oSzLTm5lME3iwQZ15iitSWI4uD8W6L
         P+K7meJLQUYo4/Mx/OJf+bJFqFEVRevylhDfUZr7qM4PMIMJ+yYu/QI5vQ0BAS5xT8hW
         4Pc8+tGfqFNrUZznVD5iT4h/26eeap2DvNe6nLhFES0Ov/3qYzlD3kZmpuQt66kXKRK+
         VLJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615225; x=1798220025;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
        b=c7mlzWKiaRc7CzORg32Ddnbc+cGwIJoLKSyfyYAu00Vbq9+V2kGlSH6kRK9XHO2GjG
         K9g84j85n7s3BPO+tiWuEkIqGgtH3G+OzMtbPlTm//Ussp/81nZr17ww7SsC4X/KaS11
         kwt6H4ey5wIC1tQYRSv/raDN3wK6/cml3cDfw4AR/R491bEdp4gzxmDOp+N0k9OnSSLD
         KTTrqO1kkvasNP9BF1gw72mv+8P1NPYz6xBvzx75V6El8Z3wPu5oPB2Bq91avfJh+/aL
         Sg0MBpMGsBtJWUEwTofSS+B7m+TS6wNHm1mgfjmAR3G+6wV/OZqDVW7b3ITw8nzBqVvZ
         Nzdg==
X-Forwarded-Encrypted: i=1; AL+hErGfNLZ/Q4MhUYY/v+E96nsY7m8ly9aFC+/dBr2CAxQPjnLG/BVK/DKg0y8ZuZ3B6gWYhqSPXHsCR7DfgjU=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uH/gpGkagw/k0jsgwE1kY3KdYUPXO+8AXdALWFVsa9nZTg45nj+
	1pA7uU30ZikYE9G40Kls+D+ZLBpeKm6b4fq7USb4j/wfOmOa9F8JCgOzyiCSH36jL0hUQzirPD9
	/ouaSfzGHvcQD+6hBeFL8xk1+XTxPILU=
X-Gm-Gg: AZFdTZdJm5rWuc6Wfn+9T3KGGCSXclDcrH+0rIf9jPZYox96FZHKUqB+9qw/5CcWaxw
	YFrHMXoFK7Pe2sY0E93ioN9rPYohxOwROWpx+GbF/xDZDAOz2nCpKTepwpu1/nKZDJfcYRMHTzE
	a5Gr1nNgTBGvtehT3mn/wyN3RbaG4AJ9PomNZI6MSuRB3imX4qugX3QO4chXaxHKm/esAdlLHpW
	Wf059GDewQ9QC5YAHk0xhAhruE/ROfIJEPwLBsZJzzzkgd9PShXtASosp6Q8VJNyZe1OznhHJ0O
	vtuUJZEm35eswH7Tl1yrOsLwp6m7Mo8OxXomzJk5TTyYuLfQI7UxwDVcZFVQZbETmcRPj9JJiRQ
	NMKSixC7h9u7yFJ6EZVZEiWsD2meLYKwE2VcADld9sIuxJW1Y53/lk/fbzNYy2f2vNphkwdgJRP
	nUP6c+fHPljTzE
X-Received: by 2002:a17:907:1611:b0:c55:9ab9:970a with SMTP id
 a640c23a62f3a-c56a36e00f7mr490712966b.16.1797615225167; Fri, 18 Dec 2026
 09:33:45 -0800 (PST)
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
From: Serhii Pylypchuk <sergiydjan@gmail.com>
Date: Fri, 18 Dec 2026 18:33:32 +0100
X-Gm-Features: Aa3M54rQzaiwO2-k-8Ssv5QBfck073uITRTr-y2FRf945uYHBKrm_HpAXNmc65A
Message-ID: <CAM6ZSYxGdWmjOnibMf6UyMrPq8oaiERO_zFPd0-L3YMA0k+Agg@mail.gmail.com>
Subject: [PATCH] drivers/usb/gadget/udc/fsl_qe_udc.c
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I hope this one is not a duplicate for you, the first one was rejected
(?) by being a non text only email.

ch9getstatus() allocates a USB request with GFP_KERNEL, which
qe_alloc_request() passes directly to kzalloc_obj().

However, ch9getstatus() runs in hard IRQ context with udc->lock held via
spin_lock_irqsave():

  qe_udc_irq()                     [registered via request_irq()]
    spin_lock_irqsave(&udc->lock, flags)
    -> rx_irq()
      -> qe_ep0_rx()
        -> ep0_setup_handle()
          -> setup_received_handle()
            -> ch9getstatus()
              -> qe_alloc_request(&ep->ep, GFP_KERNEL)

Allocating with GFP_KERNEL in hard IRQ context while holding a spinlock
can sleep and trigger a "sleeping function called from invalid context"
bug under memory pressure. The other IRQ-path allocations in this driver
already use GFP_ATOMIC.

Use GFP_ATOMIC instead of GFP_KERNEL.

Signed-off-by: Serhii Pylypchuk sergiydjan@gmail.com
---
Found via static analysis on mainline 93204efc9; not tested on hardware.

