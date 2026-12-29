Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3258606A31F
	for <linuxppc-dev@archiver.kernel.org>; Tue, 29 Dec 2026 00:18:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CLS3IqS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jyv2M3hqWz30VT;
	Tue, 29 Dec 2026 11:18:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::729" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798503531;
	cv=pass; b=LIxf8drP7dllhbV3mmCGuGC4tSHBA49YhML4L1Mrx8LJdppZWaCU/KrWktNUnKfpUTHk1AorMEzzbWeJYSmTWKtK/Fc2BiTA7vdNM0Qx2lHelkIZcgIDYb2ehqKPUUf357BxZIgQXw1kub+1S80PHKheAfyG1LAz1Di1fMqM6UECfrYYj2/IBwvaG6qmgNch5811jqETxF0JHyJSVOpGkKJbAll5ENSL90LWSWdep00abROOjTTLq1VxHvB8Te/Qt/Osz4XFdKaQoWBGwgEVbS5VVUE8BuVo28BclXnW/K+76E7OID4qZKJCVbQmqq3wNSjt588WIHUF4vN89SWmNQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798503531; c=relaxed/relaxed;
	bh=vdHi91z3CT8LxLujoG6/iTWIro7gu6tQgH0bcK4/AMU=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=YTx7BxZ4lQFFQIm3PfVOV6zYX52Wp2Q8SnhB4DS3xLj6OTfGKFZ3s38fSwiM/b4za9ztJ67O+d34Zetp3ByzCPz10v6tYWF9cvkir8Gg4HbUSfm4L+wy74QH6Wg9MYT9pQYUelylkZZ9dGvjUEICu3B2ipz5tM3A6PPVpVIqR1wAUrSwqj3HhcOwKcDfvfqm4Qy14L6ZtXVIuOVpzzrU6j0h+z3wIqVdKpVDvCSW7GFWvVeVuTZ2qZNU/Wvl3UQyjhbXSO7uBxZY9CWMcc6OnQ9JJKIQrq9WCakvlO4/8zh50qPBHa7XDQg3bEHcmFRd4F9/t29PwkKGD0I+5cE5TA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CLS3IqS; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::729; helo=mail-qk1-x729.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0CLS3IqS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::729; helo=mail-qk1-x729.google.com; envelope-from=utkuerol71@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qk1-x729.google.com (mail-qk1-x729.google.com [IPv6:2607:f8b0:4864:20::729])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jyv2L5s0Fz30FB
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 29 Dec 2026 11:18:50 +1100 (AEDT)
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-95270c9b52eso641731585a.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 28 Dec 2026 16:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798503527; cv=none;
        d=google.com; s=arc-20260327;
        b=HaV8L//HikdsHbK5aYLjLxZpNiGt+/o1OKbswTL/Mcc8sX+zokaPjJkETPoIYOPTG3
         K6DEdWtF6XdAU61DjOuZK60BgLmpmkzNxiSImmtNXIHQMNzlxS5n+w3UiU1ViaWVcDSz
         3G7RKEPv+2K1UqbZdiLVl1mr3QL4neqxkN9sJD6J4lR85oHaeqlMI3ghVYyqjueX5c+K
         ajgclf01SgyrspKdIb7hHO5JaujWvnmCdL4Xan9X8NuqZ+80Atw3HO/rfAZyzjA6u9zV
         wsQp/tsxARS9eeOzBNhvkxattEquwrddAhaBEystduEDfHrPi4mbF6zlQ5BvSvs+8Vln
         Cw1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vdHi91z3CT8LxLujoG6/iTWIro7gu6tQgH0bcK4/AMU=;
        fh=t0AwQSsaV68N+NmJ+mqIk1KndfgqBKjJw9QCohyqa8g=;
        b=PTE4cssxe4gVFlztRhVl4QFXwLxmXR2czM89Mr8CVIQczQQI0gUhlpw+kWRExpuGd2
         ZcIiQHOsS2jq87WrobWFTxl1Mv28waXhxOC/K2M+qu327Q24e0fC4c41tH91v/IS0WoU
         iROBktJXLuy8VpG0BftPj8C42ImgwQ+MWyOa/rMOhgRMpwtzf31FTxe7Cd/AhwIns9M9
         iTGWY4UYC4t4LrwMAiRYDGNnMiydfKCKDm3wIevxeOYgot8r3QPYnnjD3YsoyIaeWZhI
         FwmPPZSNK93YeT/wciFuxu+bBpYsXDQt7TaGuaKEUz4vbWs45IM3uo/uPda55jyKZTRW
         aPiQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503527; x=1799108327; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vdHi91z3CT8LxLujoG6/iTWIro7gu6tQgH0bcK4/AMU=;
        b=0CLS3IqSoEBYakV6XDuLoGZXdlaZT62CgJPamtURAvXCJWvHxJmSzPkEYJeVBVCJyR
         i5N96Fr9Vc/hSIajzuUYh7ST6AHjnF4TY/xIl89IGzeeYliGroHgrYF5eBwPnAeW/zcp
         /7ccRAxooTsLcyhQilPw2lMl8/mUxO/D9vSGzYUAAJArTf0bpyvFGIViPV1w5f6xVkEX
         5Ugj5uw3qitV2ywXMwi7eTAtn7oGucWIpB++rjn1fwa/6wg3sLBTz9Qez4MpbBGrFOD3
         RBcSYql7oc/unabiaFQ302EHPxfg21/hP6gP2SrUirwFJehWkqi/1hchVgMjORX4LXVv
         OUXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503527; x=1799108327;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vdHi91z3CT8LxLujoG6/iTWIro7gu6tQgH0bcK4/AMU=;
        b=mKwAkE366AReaEpgM0du48sqcKQCDrL2QUK6TFbupVZLKE7PihJbOpWqh7mZWtl5KN
         8R36qx2B6W8jKguZaTCWFD5hdfiD9aIg8Y50UdwNP8AW03rNWtxX/fFXGc1hfOxFVHO0
         16zQJrGecAYHwFF+zkFk7ABohY2qhLYdItUmKdzNFSQbZR785y/xflCB2/OBoc6xNOLn
         UywEerTinkCFS+/mQ+/rK+5WQQTyF/M9omKGihKKpfG5ymhLg6itEhed4BfjnpcXnk4W
         a7VWkxdRYraqx12ElLidRR/CSxo/5LK8DP3BQl4FscubOEyiY2ztvyZ5rFYfyDaqk4XS
         9JMQ==
X-Forwarded-Encrypted: i=1; AL+hErGpNBQ3iUz0HrpbSD/k85gARW3WJN+LZYnVYGRTaDs+KjOx4Fqp2WjF2aUhWyUCdVAbdn2l15mIL7GVE90=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHZdRCi/gL5oBJGpPCSw0mguy7MZ7bz5V9E3HP4inkJbx1jOeby
	qczNmS+qQl7UKq95k1VD3t2+ewwmXTCRgVofWmedwJBwbu0gTlxFS3IaZuEDsLdudkG8GubYOjs
	A1uNhaTCevhSYanJxpjbGBf7LgyWH2jI=
X-Gm-Gg: AZFdTZcD6Ji6IBBT3XrEmtnQmS7K52mZo9rhUNVRjUlIUBsY9n0/hmrJgrOIE/xxsQ9
	cfrzOioFxmnOtyiHIE9gPfjYrIsNPVe29y/XEBO/xABBKhx3bEGNDXx48aBQoUV5uV0BFepHwga
	oY4Hfd9hcxiiDG9GX7Swk7F+sDRNXcVf2qCy9WbfOULx5ote3B0eo2dgbOklH9d6vSIz/mP1I54
	4FbS7zfkq3Haq9lQBgRPUPtY0tcLNFsacLgUW8TUzqLnxTHxODv7QQ8/J2h1ooaSNvEQZVE/NUl
	Jkmuz4H7I3jDiUPpu1mUTdW01GtOaiucrD8T8EMQkQPO3LLdf5zlrK0DPjc60wn1/bwP5AWyW9f
	Fttayd8f9Y1Ice8IRF25TiPQjuhXNVrLoW5egVD6PPnlXa0mES72hsoPMcwI2j2GCa5dCb36Ykw
	MtDXUJpehv8/fzIL5Qv81OyVyMgv4EfWBjnHyRmZcTmcLB3cCUCnQHNc8b8zSkYrMLvo9EGqobj
	Nn7iw5dGXVbSRgV+cfYmp+Pe4/jhM/EWnFIlZ+0Xz4alr1s/Y+0
X-Received: by 2002:a05:620a:4448:b0:93e:c12c:f148 with SMTP id
 af79cd13be357-9562bf09f0amr3561188785a.82.1798503527170; Mon, 28 Dec 2026
 16:18:47 -0800 (PST)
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
References: <20261228221547.711994-1-utkuerol71@gmail.com> <20261228231150.734223-1-utkuerol71@gmail.com>
 <20261228235619.48925-1-pepe.schlehofer@gmail.com>
In-Reply-To: <20261228235619.48925-1-pepe.schlehofer@gmail.com>
From: Utku Erol <utkuerol71@gmail.com>
Date: Tue, 29 Dec 2026 03:18:36 +0300
X-Gm-Features: Aa3M54oWcrOEUdfkIiYwawEJ9sITyyfNt0foMIg_0BhXzfUWL3PgUMoy2xaidng
Message-ID: <CAGReD-RVvsK7pNO9ZnOMwnJbtebUGv=KVhuUMFFJRqeSpSdygg@mail.gmail.com>
Subject: Re: [PATCH bpf v2 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: bpf@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Hari Bathini <hbathini@linux.ibm.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	Naveen N Rao <naveen@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Lukas Stockner <lukas@lukasstockner.de>
Content-Type: multipart/alternative; boundary="000000000000dd492a0663babbd5"
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000dd492a0663babbd5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, Josef - much appreciated, especially the testing on real hardware
and the unetd/CLAT data points.

I should have found Lukas Stockner's series earlier; apologies for the
overlap. For those following, Lukas's series


https://lore.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukassto=
ckner.de/

fixes the same MOV-folding miscompilation by keeping the optimization and
adding the missing conditions (MOVSX off=3D=3D0, ALU src =3D=3D MOV dst, sr=
c2_reg
for all ALU ops, and a jump-target check), and also fixes three unrelated
subprogram calling-convention bugs that my series does not touch.

My patch 1 removes the folding instead. I think removal is worth
considering on its own merits: the bpf-ci review already found two further
holes in the keep-and-fix version (patch 7) - classic BPF has no verifier
env, so the jump-target check is skipped (reachable from seccomp/socket
filters), and the verifier's zext rewrite moves the jump_target aux so a
rewritten target is missed. Removing the fold avoids that whole class and
is trivial to backport; the cost is one register move where the fold was
valid. I'll defer to the maintainers on which approach they prefer.

My patch 2 (masking the 32-bit shift count) is independent and isn't
covered by Lukas's series, so it should stand regardless.

Thanks,
Utku

Josef Schlehofer <pepe.schlehofer@gmail.com>, 29 Ara 2026 Sal, 02:56
tarihinde =C5=9Funu yazd=C4=B1:

> On Tue, Dec 29, 2026 at 02:11:48AM +0300, Utku Erol wrote:
> > The patches were tested under QEMU only, not on
> > powerpc32 hardware.
>
> Hi Utku,
>
> I tested both patches on powerpc32 hardware, a Turris 1.1 router with a
> P2020 CPU (e500v2) and Linux 6.18.68.
>
> The merging also breaks real programs. The verifier often puts a zero
> extension (w0 =3D w0) behind a 32-bit move, and the JIT then drops the mo=
ve.
> It is the second case in your list. In OpenWrt, the BPF program of unetd
> that lowers the MSS of TCP connections does nothing because of it, and
> tcp_in_udp_tc writes wrong checksums. With patch 1, both give the same
> results as in the interpreter.
>
> The shift_counts test from jit_insns fails without patch 2 and passes wit=
h
> it. I built it as a small standalone program.
>
> There is also a series by Lukas Stockner that keeps the merging and fixes
> it:
> https://lore.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukass=
tockner.de/
>
> Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
>

--000000000000dd492a0663babbd5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks, Josef - much appreciated, especially the testing o=
n real hardware and the unetd/CLAT data points.<br><br>I should have found =
Lukas Stockner&#39;s series earlier; apologies for the overlap. For those f=
ollowing, Lukas&#39;s series<br><br>=C2=A0 <a href=3D"https://lore.kernel.o=
rg/linuxppc-dev/20261201165313.413960-1-lukas@lukasstockner.de/">https://lo=
re.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukasstockner.de/<=
/a><br><br>fixes the same MOV-folding miscompilation by keeping the optimiz=
ation and adding the missing conditions (MOVSX off=3D=3D0, ALU src =3D=3D M=
OV dst, src2_reg for all ALU ops, and a jump-target check), and also fixes =
three unrelated subprogram calling-convention bugs that my series does not =
touch.<br><br>My patch 1 removes the folding instead. I think removal is wo=
rth considering on its own merits: the bpf-ci review already found two furt=
her holes in the keep-and-fix version (patch 7) - classic BPF has no verifi=
er env, so the jump-target check is skipped (reachable from seccomp/socket =
filters), and the verifier&#39;s zext rewrite moves the jump_target aux so =
a rewritten target is missed. Removing the fold avoids that whole class and=
 is trivial to backport; the cost is one register move where the fold was v=
alid. I&#39;ll defer to the maintainers on which approach they prefer.<br><=
br>My patch 2 (masking the 32-bit shift count) is independent and isn&#39;t=
 covered by Lukas&#39;s series, so it should stand regardless.<br><br>Thank=
s,<br>Utku=C2=A0</div><br><div class=3D"gmail_quote gmail_quote_container">=
<div dir=3D"ltr" class=3D"gmail_attr">Josef Schlehofer &lt;<a href=3D"mailt=
o:pepe.schlehofer@gmail.com">pepe.schlehofer@gmail.com</a>&gt;, 29 Ara 2026=
 Sal, 02:56 tarihinde =C5=9Funu yazd=C4=B1:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">On Tue, Dec 29, 2026 at 02:11:48AM +0300, Utku =
Erol wrote:<br>
&gt; The patches were tested under QEMU only, not on<br>
&gt; powerpc32 hardware.<br>
<br>
Hi Utku,<br>
<br>
I tested both patches on powerpc32 hardware, a Turris 1.1 router with a<br>
P2020 CPU (e500v2) and Linux 6.18.68.<br>
<br>
The merging also breaks real programs. The verifier often puts a zero<br>
extension (w0 =3D w0) behind a 32-bit move, and the JIT then drops the move=
.<br>
It is the second case in your list. In OpenWrt, the BPF program of unetd<br=
>
that lowers the MSS of TCP connections does nothing because of it, and<br>
tcp_in_udp_tc writes wrong checksums. With patch 1, both give the same<br>
results as in the interpreter.<br>
<br>
The shift_counts test from jit_insns fails without patch 2 and passes with<=
br>
it. I built it as a small standalone program.<br>
<br>
There is also a series by Lukas Stockner that keeps the merging and fixes<b=
r>
it: <a href=3D"https://lore.kernel.org/linuxppc-dev/20261201165313.413960-1=
-lukas@lukasstockner.de/" rel=3D"noreferrer" target=3D"_blank">https://lore=
.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukasstockner.de/</a=
><br>
<br>
Tested-by: Josef Schlehofer &lt;<a href=3D"mailto:pepe.schlehofer@gmail.com=
" target=3D"_blank">pepe.schlehofer@gmail.com</a>&gt;<br>
</blockquote></div>

--000000000000dd492a0663babbd5--

