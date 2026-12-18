Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54273606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri, 18 Dec 2026 19:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+vr833Z
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrddB4HnLz3bsY;
	Sat, 19 Dec 2026 06:53:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::52b" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797614700;
	cv=pass; b=dP0JcAM9S3Sg1W0ti1beNbuRyM6Nu4uTQjnWeuu9eHJZHinVCYXlf9X/Ocev7rkQvULlPw+FMwC6Fomdim+bFGgo2gG2XZTLn47QF3jyHrEWlCM2YNLiVajf3EV+dl0eijbopYvjKSmUZzgtZd3kB4sP8f11JfB66e64dexjiWz6udVbgT6+o/N5NYBBakN1f+3wPlz/axHEdBXNvROLm3GuKIgAW4tLByc1v208T/QJPo43ur+LaJasVUJOwLQZON3RqT0zWESobDm3FY8ucUtujBL6L/tAhSp5hNGriz6NfjUbpr8XhKycKFz6dQIhGiDZ1A+E9AK7m/V/LF3gXw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797614700; c=relaxed/relaxed;
	bh=Dgv9EAT2l5XL+XX5wuDHAOoGvwkc61YAeQFrnabiGaE=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=dV7QmC4GYFgppUi1X9PB8RceSr4ENpv7JK1D2ZiKUPT9feCHjGCy7phXw8eYfSCPE+tcobB68eOY+4UDVQnXzYJ3cBqBWpzhlM8dA3WzIxjvD/FjL7ukbarmQdNqYzYk9ftOk5NfSCHaRm36SyCW+348rqvgZsW5LBg9frZ/sQhGmx+ktIoAN3IUyPA+2Nx6ehivZDLGwOvk+p46XRdehGQmGUREkxmwt6fjPXC+ArcXNZJsETjQjM3g5zvSAuYIe3AgsTDnMmK6MzgaHr38KV9k1GRAjCj5R70T36OyQhSiAdLr1dC6durNsPy48+XMreMwbPJN2w1NKbKCfVX+2A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+vr833Z; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com; envelope-from=sergiydjan@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+vr833Z;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com; envelope-from=sergiydjan@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com [IPv6:2a00:1450:4864:20::52b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrZKR5nPxz3bqZ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 19 Dec 2026 04:24:59 +1100 (AEDT)
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2982227a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 18 Dec 2026 09:24:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614696; cv=none;
        d=google.com; s=arc-20260327;
        b=rXJhgkjI8dNBFpxvDXpD5RpfOlqVz7nh/PwAVKKSwA5HX5UDYYWo+VKzKbnISxyfck
         0IvaXNfmuXCZU3qAexK0D8jlQpCjv5IHLYxGCXHvTwKzvM8Eh6rZsCO0qKESGWx6nYQT
         H5e7DBWdHdN3N7/EgS2id226tQnAhr6ZYA1BIf0pkqIaGn/t9jqH9f8tJ2hQtfWnHd+g
         b5KryxmhK79yrN9Rb4iL+6mX0qXO0MK6tbbELqAbFvAjSp343ahvyCn0FT/xsXNOQcVf
         0zRmPHVSMSpkFtvhq3HMEG/11vfd02k2Rd4xBtmwzP2+RoRnUnCA70i9E6mTQlIbBucv
         v75g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Dgv9EAT2l5XL+XX5wuDHAOoGvwkc61YAeQFrnabiGaE=;
        fh=IljV4IVsL0JChvA8kC4fSpyH7CLk7edrpPlfSphF/i0=;
        b=aG7bwilOKAaaBDzOjoXmmQk2xUuOlhFKPoY27xxnIOaW7YvPaLfmBnh+U3E8R5X+gh
         zQ+hp/AozomHWp1F1jTM2wFizxd4/vz10dtOyxYcFPKNFm3bXD2yXFk1RgM8c+UQp7e1
         wagY0wRGYYOvF/lmTocshNaEnOBSQt9pIFkv7j7TOp8g8ncLOpDM4IzY2CaojEBmiEfL
         n44ucb/5QY6HUUSPGQDzIShxzs2g/tJSkkagLIQO18DMBEE0vu7Riq1YpKxQXCwDx18R
         KrAyvex+OljNolMkYufC8cytKJAsVH7/e+doFWmIRy/Npqz6s6tVJnXHJNVYgCcqi0rB
         55Iw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614696; x=1798219496; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dgv9EAT2l5XL+XX5wuDHAOoGvwkc61YAeQFrnabiGaE=;
        b=a+vr833ZXsOFMDEzlY74TpGXgWEASlhWH29ozkW8dN5vXOjR0V5GaDEnnVLOSsRqk4
         yk7k5619JGCYSXswPcIhiqtsfXBicuOtpIaOQ2/jRyfvx8blGc86a+Ug0XVKauJuNiaf
         BEJQk+V84EUjgjDVEN0Mbo3/qVHAMggGKBzCZQap5aTqWjL0D8NSPa1jIwC/QpWHW+bv
         RRMNUHVZe1+ST/SsIMclUdMqviTcZVRJokNo/jJYtCvGe/BRPueH8vfWIEMwCX+vOKxl
         RB2qYgMY8V/uj80q8R/IGQyGwlxbEIEIhvkl+/etCG2YMJq2FVuXOCa3yLGqYHTJ3gXo
         y2Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614696; x=1798219496;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dgv9EAT2l5XL+XX5wuDHAOoGvwkc61YAeQFrnabiGaE=;
        b=NBgLedcgm+YLUWj5geb9VLMB05o4EixCpR1rdSAUx5k7h89tTMlmCOZhgJSSppmcKI
         AxGXkZBwTCdExLtmgOgA1fT8/IvsmbeQ2QsZxGz63ZhzcrfIoxXrOZO8wn0D7ckYNCOp
         bf2gZ1n5K1+jI/llQsm3GfkCngzGM9ufMIwjPzElHS5MOWVIQcwpbu9Q9SdN6JONzsaV
         soYVt9R51kfKaKZCIe8z1kQZ5DMObrKr7MtmadThtPmaHv+fQ+y3wXiO4EqOKtFETVut
         rShS9kZ6BjFEsj248peXg3a+0RzK4AmbeTmejhRXrM2TwmNC7PAtmyDGPqrBT1dQgqFb
         Qz7w==
X-Forwarded-Encrypted: i=1; AL+hErHRDSwX7F9U/FXe7vr+HoGAEtZNsIx0RpoueZpbl6BtY77N044uxSGDWyTnzPphYCeuh1tLt9scGA9OOeg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uED2Gv2ZThOXswDQPiz9wbHuhJDYFd5qVeRFyaHcFbhUvbSx7Nu
	1R1wl/kg1Z2GpD2oaR9kDaaJGoVlJigNE4YS9vPNoSQ5ImH4lLdPlnkmPuQPUJQqPccni3d69Gg
	y1gpIL6/Km4P6arl8fwji2/e8/Wr9bOU=
X-Gm-Gg: AZFdTZe+Hkf9gLPSSY2R8ONUsQAI9sbiOY6Ia9Tbfi9K+SwMIXakEYD4sWllq++GQ53
	cnmijOhJ1iix6JBmDi1c4ZczoeNIKQf2Gfl7x7eG8BvRDr+0cmLAqtr2V/9JQehJBc+8twYf1bw
	VOcPh9RiRMH1fdcBcn/+bJ2yV5VzM9kBToMDQixLB7bd4Zp8Wg9X6vBGiTe3vV65tbMSBin8+Bw
	bZB+0T9Fenl7+nSlcRxs7W5DYeKvpwNZWJdPSa6MKLsFIcK3rc9hCWhe9FBspFMkHZXcoTjSbHQ
	Ev0DyCyhbVgu+Un5iDqV7LPsE2ski3DZVT0LB/pTThHkpEweYJmn8bipvUMLmqJSvM3xZyPRWZ0
	q7DkRvXtJerhRpO7oV5cesAU26OMYCbeY/HwDxFH8c/pmKFzxZjaoqJouXUZZTEbB276ZsadNLT
	21R1y5C7R+pnHWOxkfpYTHcvrF3h05wPm/xw==
X-Received: by 2002:a05:6402:c704:10b0:6bd:817d:a840 with SMTP id
 4fb4d7f45d1cf-6cb34aacfafmr3142454a12.22.1797614696029; Fri, 18 Dec 2026
 09:24:56 -0800 (PST)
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
Date: Fri, 18 Dec 2026 18:24:43 +0100
X-Gm-Features: Aa3M54pZ-qyxN51Kj-jfp8kdR5LnK5xqlGoF9YxsELb1lUG4AuWi3gVIbWEXXLc
Message-ID: <CAM6ZSYzoZGp2M7hPH2qJoiQAg5QZueRKzAjw8f-qGu61yR95TA@mail.gmail.com>
Subject: [PATCH] usb: gadget: fsl_qe_udc: use GFP_ATOMIC in ch9getstatus()
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000665fb70662ebc991"
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000665fb70662ebc991
Content-Type: text/plain; charset="UTF-8"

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

--000000000000665fb70662ebc991
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">ch9getstatus() allocates a USB request with GFP_KERNEL, wh=
ich<br>qe_alloc_request() passes directly to kzalloc_obj().<br><br>However,=
 ch9getstatus() runs in hard IRQ context with udc-&gt;lock held via<br>spin=
_lock_irqsave():<br><br>=C2=A0 qe_udc_irq() =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [registered via request_irq()]<br>=
=C2=A0 =C2=A0 spin_lock_irqsave(&amp;udc-&gt;lock, flags)<br>=C2=A0 =C2=A0 =
-&gt; rx_irq()<br>=C2=A0 =C2=A0 =C2=A0 -&gt; qe_ep0_rx()<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 -&gt; ep0_setup_handle()<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 -&gt; setup_received_handle()<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 -&gt; ch9getstatus()<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 -&gt; qe_alloc_request(&amp;ep-&gt;ep, GFP_KERNEL)<br><br>Allocating wi=
th GFP_KERNEL in hard IRQ context while holding a spinlock<br>can sleep and=
 trigger a &quot;sleeping function called from invalid context&quot;<br>bug=
 under memory pressure. The other IRQ-path allocations in this driver<br>al=
ready use GFP_ATOMIC.<br><br>Use GFP_ATOMIC instead of GFP_KERNEL.<br><br>S=
igned-off-by: Serhii Pylypchuk <a href=3D"mailto:sergiydjan@gmail.com">serg=
iydjan@gmail.com</a><br>---<br>Found via static analysis on mainline 93204e=
fc9; not tested on hardware.</div>

--000000000000665fb70662ebc991--

