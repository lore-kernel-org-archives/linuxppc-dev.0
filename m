Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A973606A331
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVw199yV
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdLJH3vs6z2xyB;
	Mon, 30 Nov 2026 21:45:03 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::535" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796035503;
	cv=pass; b=P3QTwdmtwUNshAaiYXm20Db9HSrw/Gb4tzuNDXsVnrs7rn89uAOjXWi6rZIHkIvL21OViPBPkzvIi/6aBDf0x/ch6SLMx3xp3hkY0polSiYp5zUnKufUJa/9rmiYo34Dfodr7lGK1hLhmNRS2QrsAwzG60RjMgy8jMnLM9mzM+zm248d/K/xIxB82VFoTxCuQqJimlIc8gI+Lf16Us+aSdJXIJJYmeClYzV0gzV2u1pAMZCJhQ3oLCuFPvncZ/l0y4phN51AYi3NUSFN74TCjL3taF6nkQd7s5os2255wYgy9pDyIe7XyLsdKCDyROM/rT6vDNWZr0mrUJCar4fKYA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796035503; c=relaxed/relaxed;
	bh=DDNG1SlIg5mtlPkq14uA4JUuZnIX4ucyUzQ/BOAPRlg=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=AIAevbszkvGv6bWPcaBK6bk7kTp2V+i7z3XyQZmt0zscK6uGrspld2/6nNTNUE0Zb7zyn6TtwUAkTbCJ6RaSNWRjQ0DWwWGked3LvIBN/Mat3yJAMZuWLT7zejEkOY2+2PGo5m4w7uldpRD/Ja87ra2dm2Ir5kWdNzCMLwz7+oqKJdJIxjMVx2vFCskn4SjwCskrV9v6QAdKN4Koqnj6QBN5cuPh/BW2Uxdx1G5IuBhux2r1rmGPTJU4OCJy53gaMQTuj33Z1aYIBzyoG2KH7zSa0BOIEDy+fjnTGAkpwq8EH5NpVerwcntj1Id5GcnuqJ/Onj9hmaWTrj/l7JFiVg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVw199yV; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::535; helo=mail-pg1-x535.google.com; envelope-from=naranjo.manuel@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVw199yV;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::535; helo=mail-pg1-x535.google.com; envelope-from=naranjo.manuel@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x535.google.com (mail-pg1-x535.google.com [IPv6:2607:f8b0:4864:20::535])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdLJG0vg5z2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 21:45:01 +1100 (AEDT)
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cdb684859cbso5970517a12.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 02:45:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035499; cv=none;
        d=google.com; s=arc-20260327;
        b=swljIr4OPqoMweVEQsSJmmn+/oUqNYn589kuNUSfyidJ1umBMR7anJ9VHFo7AFmdUQ
         Mm4Rp69Plspo2u/m9Pvqonml48VIzf4uvWy+9UyS/ITFEruzpISuXOya3vHJ3VpFT8WB
         9zbfNImQ9aXxsOwa0NmZeuTg4MJjXqt8DxdnUpcNJNmb5YIQTWkOJtM/oUpeX0Z2g6e/
         id6o9kzCdAGmTije8ObcRvR2/ArXupEx31fEjYa74GjmFb4p3eQddNhWgW5S4syDgXnm
         YU/leeS+ZHKOV2/ObhVCUL0+QR2I0Er4OVBfG58LRntSxq8tRd8AB5YyXmO8WB5982ex
         lkSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DDNG1SlIg5mtlPkq14uA4JUuZnIX4ucyUzQ/BOAPRlg=;
        fh=EtUQpyv0zh7XE9DH2O7GJGJFay/Ix/MUQ7heZnZbJe0=;
        b=pk2C4vwXn0w9n0VzwCI/L7OWG0AjQ+Cz24jjSQgAM70/jzh879iR+QyGoSR/FcnVwL
         U0DueCzEHEIgwrf+nVgm0tu1djo0NjLeViuSZkcNCRt7BeGZqKKcrA6ULclS0WisVB/j
         SKWA2hG7Kg9xmZaGkvqXX7zkR2PSzNKpF7MoHWCRvlXQPoQfo/QyawCGh+c2QWX9XAAb
         HBhItFXZArfzq8HJ9SVmluMte1eNuF7WSK8cN2Qvhxy6I6PbUTGTmbobxUyYv7eZRf5q
         rC76cseFG8fhBBj1iwDNSPYYQbJ8Gd802qIxvnTnB2KzIk0w+QMMumKsXBm1vZFMzcsX
         FWjQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035499; x=1796640299; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DDNG1SlIg5mtlPkq14uA4JUuZnIX4ucyUzQ/BOAPRlg=;
        b=hVw199yV6J1J9lT4Up+81/CF7kB/W5WSixDnbouz8uCLa7ipPAoBwyxtooZvQYJV5W
         Eb4ENdJoEM/i0RVLaGWlFJKRRaPWVSk0WwQYAPXVGdvRLcwSC56aDhBi8mGYYk2GLJyA
         r0sKuCNgBeXzjQ3w5ELlZYi8zyZdAQX70mA+GuXm4XzaU6hitR3SrVVKdCfIokR9htGg
         VHxX1roKQkm4+Az11RKv9Ys7QoyfLjXelD3tz5us4E6Anvw50k+Y4pguoU7gQbZXI8iL
         lbAyibFpM+qrRUrlmHEM5Opu8OxfU/wsof074kct09zIpS4Ki2whYhT9GuD+PjZLKI+q
         UzwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035499; x=1796640299;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DDNG1SlIg5mtlPkq14uA4JUuZnIX4ucyUzQ/BOAPRlg=;
        b=EguwGn4qBsPU4slS/rl+0ke7Gj6ONte4hS5Ac52Oolqy5msV1zROpDGI34ce2eG5jD
         ik4nFn6wUUN7KXNg/0/fcAaVwdAjn9ekMC6kPTXFsNQiPogHjeMjp99quLGjuzVBZrpS
         i5Dy18wgRkuYdC2mWxzhqUC/aZI8fUKHNMcwhhtlEFNBQ3MDyiis0a6ns0G5hdxKgEg/
         oLTc9hL6IOkVbJZIm9qUHBjnBpfZrJNbae/aWWFJ6SWBswptT+WY6ZflfvvwgaPMbf+S
         NW9FwNWj1r2nJ/9LoHCC7k1GIAMqVCfqN1bMOtxzbmXjmDUM5IxPdoo4eyd2Upa635z+
         DFNQ==
X-Forwarded-Encrypted: i=1; AL+hErEhn3v5MBVJAgrlS+5iKaAFMNc6vLepg9+r7gHaMMH+b3uPijBZyv+ZnmKdMJjBXaruviwJJ36uR1H3Q1Q=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8eu0dbT3VeTTItj3wCWqksNDavmOM0DpEysVOUtfznS69bHbht
	6pFCD+tcOCqfzjp1hnQzTGvovAEOzJsqGzBE+o3a2fH38UNRwuj6Et4tCH8s7osLEyAT4XrIv8F
	uWjtALAwwI82Kh/gR3armKcni2JF5Avs=
X-Gm-Gg: AZFdTZeyzSkkMutKrueNCakAD01RetjBdBS7OPbFhD8f+L4FZROkW9WONiMfLGD0jPO
	tNOyjg4yjjz/e7mGI0R19/FpzsLGCjWOZye/kk6Z3nso+6BcrWaGzzbcZC+8yfBssYEkVh1YPib
	9lfJ3vCtTYDNXJpTcWpqNueUA1vWNPesWyPdbREizBe3/9xLahhnZBLbXtyOanp4OOJmPrqvWjI
	5YOcRtn7SE2Cft9wWCmMhUB/owxBh9dLeP1haJgXeAQFkUnt7Alg9w8G7s4VF1LMANeISH3dTWs
	11gYTqIB1GnorjOUOFV5n4evthNvDKGDLoGL0Nvuq+y7YGs5hv2QY5Gnqb79XEDb7eOcGM+wZF3
	EWkusWxjZqSCNOp33dHH7sjQkNMMtS+4=
X-Received: by 2002:a17:90b:5543:b0:3b0:a1af:e4fa with SMTP id
 98e67ed59e1d1-3b41c9e4290mr33984993a91.24.1796035498670; Mon, 30 Nov 2026
 02:44:58 -0800 (PST)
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
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com> <aw1NUZlvl3cQdsfJ@hovoldconsulting.com>
In-Reply-To: <aw1NUZlvl3cQdsfJ@hovoldconsulting.com>
From: Manuel <naranjo.manuel@gmail.com>
Date: Mon, 30 Nov 2026 11:44:21 +0100
X-Gm-Features: Aa3M54r1Xqy72J1LB57tDAGvcVI8FiXfGYA_dIId9aQNa7dslAX3-Wy5w9bXts0
Message-ID: <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: multipart/alternative; boundary="000000000000e6ffb006617c1922"
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000e6ffb006617c1922
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Johan,

Because I was part of the company back then and it wasn't a sales success,
it was used pretty much by us and a few other people who were not really
Linux people.

I'm fine with it staying in the kernel as long as it doesn't create any
maintenance work for you.

Manuel
-----------------------------
Naranjo, Manuel Francisco



On Mon, Nov 30, 2026 at 11:17=E2=80=AFAM Johan Hovold <johan@kernel.org> wr=
ote:

> On Sun, Nov 29, 2026 at 11:03:51AM +0100, Manuel Naranjo wrote:
> > As the original author of the aircable USB serial driver, I'd like to
> > remove it from the kernel. The AIRcable USB Bluetooth dongle hardware
> > was last sold over 20 years ago and is no longer available or testable.
>
> Why do you want to do this? And how do you know that no one still has
> this device and uses it?
>
> After the driver was rewritten to reuse the common implementation in
> 2010 there is not much driver specific code left so I don't see any
> reason why we would drop it now.
>
> Johan
>

--000000000000e6ffb006617c1922
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Johan,</div><div><br></div><div>Because I was part of=
 the company=C2=A0back then and it wasn&#39;t a sales success, it was used =
pretty much by us and a few other people who were not really Linux people.<=
/div><div><br></div><div>I&#39;m fine with it staying in the kernel as long=
 as it doesn&#39;t create any maintenance work for you.</div><div><br></div=
><div>Manuel</div><div><div dir=3D"ltr" class=3D"gmail_signature" data-smar=
tmail=3D"gmail_signature">-----------------------------<br>Naranjo, Manuel =
Francisco<br><br></div></div><br></div><br><div class=3D"gmail_quote gmail_=
quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Nov 30, 2026=
 at 11:17=E2=80=AFAM Johan Hovold &lt;<a href=3D"mailto:johan@kernel.org">j=
ohan@kernel.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pad=
ding-left:1ex">On Sun, Nov 29, 2026 at 11:03:51AM +0100, Manuel Naranjo wro=
te:<br>
&gt; As the original author of the aircable USB serial driver, I&#39;d like=
 to<br>
&gt; remove it from the kernel. The AIRcable USB Bluetooth dongle hardware<=
br>
&gt; was last sold over 20 years ago and is no longer available or testable=
.<br>
<br>
Why do you want to do this? And how do you know that no one still has<br>
this device and uses it?<br>
<br>
After the driver was rewritten to reuse the common implementation in<br>
2010 there is not much driver specific code left so I don&#39;t see any<br>
reason why we would drop it now.<br>
<br>
Johan<br>
</blockquote></div>

--000000000000e6ffb006617c1922--

