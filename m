Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D08606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 17:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKqsnluM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnW6p6VFnz2ySJ;
	Mon, 14 Dec 2026 04:50:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797184210;
	cv=none; b=i6VYGhTa69sCAITFhKomR0hIv9nxz5ZtfM1f2nWKanRnrNddCUrfuHCC981RvGZaZEBTKH9wK05qsCJFhEPGQ6BZFiPk8L79TAFssSGfp4ABxRpdWiEs1UwcQaVekbp8TV+U5Vz+B5fnM2y2AbUw5NVlZAsI5HV+tOPdJtKCUu/R75sl11Tzv4UsDuuCHgdZg9/woFf6XrMvtKkv8zJZVqzja4kzzny+yENoWRm0a8j5ThY+7A3ujEdyJPo5sw7KLVQE5Mpb8Q5WXVXJthrHccBVPWP85KjHHIE0cy8S1TIvtiA8iWzZcujCEKMwASWFEG/5Lhme8yBd6oxM640+fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797184210; c=relaxed/relaxed;
	bh=LwEDPpxKIVCbt+6e8x9Ifoo2SOvGHSMko+8QokA1GHo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=fCDZbg1DbHKPFmvueUepipyemP5oR8Pwm7ZD7rEG+bRpERlyiCaUFYJLLPG9X3/9WJIuJdgfxpk8qzqZdBmjOwpAZzLbDXX8LfYWhWJvj06UJHr8hJppVikhpJUoGit/YgNTb6s+FWMs1tjpZ0Mc6ZLD9vEhEoHHrgP7/IO9wLuDAnutMHqs6EFVlO6N5l8DfUPCIX32CZ2CuhMrMWfiGo3rxqu90yf4q7g6z9RXeSu7akHeFRlP4pX9KvyB7sBk81b5nO6oevZXo9sCDTXj4Fvs+PTn7ObVzWrks7Mvb1D7Kqi0ON9UM1rB9BsOqi3uM6Kj5DP/+LIFEZg7/Ql/Pw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKqsnluM; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKqsnluM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnW6n4Mh7z2xqt
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 04:50:09 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AE1AB6151D
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 17:50:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 642CB1F01567
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 17:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184206;
	bh=LwEDPpxKIVCbt+6e8x9Ifoo2SOvGHSMko+8QokA1GHo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bKqsnluMsGtmaaozT3Od1iygDYcMUiyuHeiIRSe5J1xfXUtDjDTLZBAhppYBBDhQi
	 ENN2s1p2ohS3+Cx9/ZibcVAc4OaYd43dSdAo5gs4GgejWZAqiFOJz80E3O/NkKZNOr
	 rTJqUes4ujubFppIZbPTCjLl/btPl/CFFnw/4TZOIt6Tc9JNjEPFcGgiJ2/cHo83Fp
	 0HrSw4B8BenH5qYyAS/FZbA8lfJsHwslUp3+J2vSRYmupNu1k5tDSuc13yyvv7SCF+
	 TfSIE0btSujzzr/IMbINxedy1yzP4XIR5VgzOqqNj8aA4suvekT0hhiVh7zd441Z/X
	 hzSzBiE4PC+PA==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso27106791fa.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 09:50:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLdwusRYqToUmuzj49JmF9LDQcZGB2k34rkhzM6kUe/eAv+s04zBwVc+PcxmjPkhV6x13L1LjqG+FBZG4=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uETA2BAyhgA+d442+Z7zCe/hoqB+n2SET7bI+TXI9c4j+kOMhpS
	wqvKD0k7EIzW6h4tsHflMG6jZvjq7Vdi49nMbZ1H+mufGetrh1vudDkB6TRfzv2gUEcfcvDToYw
	Pr/Am11gQ9LoIJQRaxrXzo55jaW28pTg=
X-Received: by 2002:a05:6512:3988:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c51897d2a9mr803417e87.57.1797184204701; Sun, 13 Dec 2026
 09:50:04 -0800 (PST)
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
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 18:49:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
X-Gm-Features: Aa3M54pBdl9smWHiW3OlXOWjpjz4J6j3sfxL48ZyrOAjWYafW2owQfghjacFUYU
Message-ID: <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and framework
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>, 
	Andrew Lunn <andrew@lunn.ch>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
	Simon Horman <horms@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Takashi Iwai <tiwai@suse.de>, Len Bao <len.bao@gmx.us>, Ruoyu Wang <ruoyuw560@gmail.com>, 
	=?UTF-8?Q?C=C3=A1ssio_Gabriel?= <cassiogabrielcontato@gmail.com>, 
	Jude Gyimah <jude.gyimah87@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Arnd Bergmann <arnd@arndb.de>, Hemanth Selam <hemanth.selam@gmail.com>, 
	Zhao Dongdong <zhaodongdong@kylinos.cn>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, 
	linux-doc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, cocci@inria.fr, linux-parisc@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>, 
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 11:03=E2=80=AFAM Ethan Nelson-Moore
<enelsonmoore@gmail.com> wrote:

> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.

I have one of those USB adapters that I used with a Wingman Extreme
joystick for MAME.

It *still* requires very tiresome calibration every time I use it...

So the above seems to give the impression that a USB adapter
solves some problems related to "analog" joysticks, they don't
really, the only problem they solve is to make it a HID USB
device class problem.

But that is indeed nicer than trying to use a gameport.

Yours,
Linus Walleij

