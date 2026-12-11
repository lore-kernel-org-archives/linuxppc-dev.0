Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2973606A31A
	for <linuxppc-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mac.com header.i=@mac.com header.a=rsa-sha256 header.s=1a1hai header.b=YPXFOQpK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmRRm0b10z30Tf;
	Sat, 12 Dec 2026 11:01:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a01:b747:3006:206::1c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797033667;
	cv=none; b=h1Odk0gQUGQJpqmj0X4oowC+zkBUfgpcZg+Sxp7J/RZUcZnEXcftYO6klgEYVRs7hlUjmoA5McqIxy76FIWyojcBZ/zR6I85dqMy0iuaRhIwMR1/X/4ftXjQ8CMDvciCYqH6xcXGThimDXPPh3DRx1pFrPacqAogrxi7c+vXT0s8/pps9WQKDXlqSAbwM+F4UeQAZpv9zR2h+r3rs3jp2aDLlxd5h1PEZIYgE4dgrl9ZbWahqBoJzdkol0vIyEbheT06FxOgAPSuPyQQ+imacxjFzoM9K/Q4/a6pEDr3TgIARpBaTJiIu11pInlKVf5aAoi1N7rKWHBrkOZ9BH5mfg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797033667; c=relaxed/relaxed;
	bh=xDq5jFArSxAY4sfhZoycKL/UxNdKyTv8bNM4Dyc/BJw=;
	h=Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:MIME-Version; b=mJOzAeN2tOEzFTEqqnKrYL0wI+VTEuMFVYq4cFrIqDaKiQ2WpUWn1qYTubyKcrsIpqsDl44gHvi1HZmXog0WIduu8QT2hHpma8dMDIDx208Ku+7tt0Eb2KbO6/JegX696Q9NJiNenb6iJC+fWQNwnlqKTPaoS34Y2iL9zRXm+0TsZm+OfPDoaoQ4ABDYod934wRkp7EiHZVs208AHo9iSFPGY+tAt/KZoXQ+DcoI2qvDbJqpVkg9yGWU1WI8P4Rv4jfdPm955XQclv97G9vXXtliJm6DduyTL5NhLf0Hx8+G2hxe4pg68fosy9KD25bY4AnKmRERh88g/pPLYcb85Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=mac.com; dkim=pass (2048-bit key; unprotected) header.d=mac.com header.i=@mac.com header.a=rsa-sha256 header.s=1a1hai header.b=YPXFOQpK; dkim-atps=neutral; spf=pass (client-ip=2a01:b747:3006:206::1c; helo=outbound.qs.icloud.com; envelope-from=cedarmaxwell@mac.com; receiver=lists.ozlabs.org) smtp.mailfrom=mac.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=mac.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=mac.com header.i=@mac.com header.a=rsa-sha256 header.s=1a1hai header.b=YPXFOQpK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mac.com (client-ip=2a01:b747:3006:206::1c; helo=outbound.qs.icloud.com; envelope-from=cedarmaxwell@mac.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 570 seconds by postgrey-1.37 at boromir; Sat, 12 Dec 2026 11:01:06 AEDT
Received: from outbound.qs.icloud.com (qs-2004c-snip6-5.eps.apple.com [IPv6:2a01:b747:3006:206::1c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmRRk2PN3z2y89
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 11:01:06 +1100 (AEDT)
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-1 (Postfix) with ESMTPS id A067E30006AB;
	Fri, 11 Dec 2026 23:51:30 +0000 (UTC)
X-ICL-RepId: 01a26784-dde5-74ef-a891-983ba9285bdc
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mac.com; s=1a1hai; t=1797033093; x=1828569093; bh=xDq5jFArSxAY4sfhZoycKL/UxNdKyTv8bNM4Dyc/BJw=; h=Message-ID:Subject:From:To:Date:Content-Type:MIME-Version:x-icloud-hme; b=YPXFOQpK0hzrxVpX6v7Db0wkYjxLXigjANpSF3N4Ezs0yu9Jcv0nZTWUDV/HgNoz5y+Luw4YHRV8mJYj/YIG4y6pZckS00LqXipbzeSluVt5i8JbLqxgoze/PJtR1kmEjzvn3fumRP0hN0wagZdUrL1ShQz0Mep6475aqKpr5/LbEtQIanEUNvYOkyoIhrIbn7L8+lsTjvDXYBUqeE5NAT+vHg1Gcxv6WLbT7vj4LFvupUqPawoebcy9ETV7De6Gak80WxlSwquOoYY+lshUqlcSxBulFzlom8fbD4U7h5NyIzAJHm8vM6u2PyoxXZgbIu49Zizk+C0Xz4aVgQq0RA==
Received: from [192.168.1.101] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-60-percent-1 (Postfix) with ESMTPSA id 3C30830007B6;
	Fri, 11 Dec 2026 23:51:29 +0000 (UTC)
Message-ID: <564bd35eeeff8236eeb5cc66503d32503a255667.camel@mac.com>
Subject: Re: Should the community reconsider their efforts on PowerPC?
From: cedar <cedarmaxwell@mac.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Dan Whitehouse
	 <drw@dim-sum.org>
Cc: debian-powerpc <debian-powerpc@lists.debian.org>, gentoo-powerpc	
 <gentoo-powerpc@lists.gentoo.org>, linuxppc-dev
 <linuxppc-dev@lists.ozlabs.org>
Date: Fri, 11 Dec 2026 17:51:27 -0600
In-Reply-To: <c8f4a84690eeb17ecab2a846c5e807af2901e34a.camel@physik.fu-berlin.de>
References: 
	<5793bff62d5995d322659d4a1d311bc4c795a829.camel@physik.fu-berlin.de>
		 <86799B87-DFD3-44F3-8A04-00972FBADF9C@dim-sum.org>
	 <c8f4a84690eeb17ecab2a846c5e807af2901e34a.camel@physik.fu-berlin.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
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
X-Authority-Info-Out: v=2.4 cv=C7B8WgP+ c=1 sm=1 tr=0 ts=6b1c8c83
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=fPXO8E_wjBMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=AZoGnDOZhPiq548KR6q9:22 a=nnXv5utoP9kPcyi8BwGP:22 a=NEAV23lmAAAA:8
 a=9Kh7OnNDYxg2_xumdq8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX+Le7QAQhBoFL
 3oCG9wtpxtriQkfSUo9YsJH9q912fGKZHNfWn8DBuxrVy1bWch3swnRlHpJEKmaa364QEqsG+PR
 tVZa+aehFqb8HTflXhZbGBn0twFC38V66TRfrw2xIkq45kyHMt+VGX+WQiMmEzFKIlfrPab91QZ
 /1vQ15xhfHnDQorQg/Gxf9xORVQXlmZqLpIAoUbIxU8RztIggdt5tMlV5IxYYuBD2rO5LY3iCWz
 f3LOiB2CuEMUVbFgkPvvCo2kJ303PddmWrHWNOaNCUMtQHa5udVNjmXaMyQdMDovrIy6zuKPivZ
 QJufhfZDoJQSHFxYigQO3UVB/hqvdMey1SXgINLHPhboEOXwLoOK3H+5S6hO84=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA5NSBTYWx0ZWRfX1A0bSTez0rAV
 Hq/uCDNHcwDfpbBG2Q1KgqWYS773lcKVCw/F0R9ZkuxjkILsfb5lIbegxzgkJKaRm4m8YVgAjpN
 F16pzPUxUCdrLCebiab4t1E/8u7HdTQ=
X-Proofpoint-ORIG-GUID: rIN1ZPtJB1LamDHHCZbgdoQoJBWqbEMa
X-Proofpoint-GUID: rIN1ZPtJB1LamDHHCZbgdoQoJBWqbEMa
X-JNJ: AAAAAAABtGTIPYQNDkLZqoCxPt/JsWQ6ByjCBd+fmjTLSsleTzP5ODKkhFcWRNY7nqTSN3
 3HMMiCS8YSjeK5qBy2VR9ruGu+9KJ6RI4FqOLvu+fil4WvaKOYnc/de9CFPp0jMjBw1geF
 HykZNXgi5L+6xtx8MJgJJvsx9KDK9MWo/Ptxrm15lqHYmbLz22PsICjYNIWSwGLmH9yml1
 g/TYkvOYQVHQKxzVHGUUgJG7v5rHgaIPEvsrs1fQmd8Jfah3/NmZe2xOs3C/+2eGJhN0n2
 f+tkl1vjz51MrfULfPjBcslmii+q9DqpsTv2iZIiJ9k5wnLNUnLkGiP8at+nghOYaB1mh2
 2Qmrb0J2AEFzp9XGljfMTQR8WlmVDG66DmV1GSjBDrP023gBGWKboARkNBGC8Axfsxw2f4
 iwDfconNfpsF7ZhpfL1T9+IVwj5gDkHl7XrKTh+9nXJGCWwR+qdgaJnFKMqGbL6Sh6wjzU
 pyXc5EETdi4Hz8ewQ7YFWI2lNVOkkc9vXSoOk1xyFn1uB7UugU+fU8TRrCCGnT+3HImNOv
 8ffKrXpopZSwfWmo0iSLVy73I9d8/X4To0yxSXAl899eGFbXAWixbovMu5EJDuhKaCmRpE
 ymmqatZayrok7A5Vpj9l/3cjZN/HUwjVfGZzpx8KMQ3UC4HtUtsgvLg9alggIcAgan2Tzo
 QuhGVJsRqW03QW/n1zwN5JSnMASVf9MVGbV8rTrD20R5CUd4zUFkuACHhBZn9Qim7DEQL6
 1UANOlcDp0iqDIProe7H5Iev29mfXMBhe2TPCDWTHBsr8/A8RVnFDO859suNS9Z/qMfpQG
 2GBpAF5jsqxZJuf+ajba2SleVau2bqG1HQG4dVooVK2tABMCdgGBurSHPeN1eXGCeKwd8v
 vzoGBgoZLmOtBwQYaMEwYnBROXmjwvVNPw/xI1JzH52G+8Rrc0iH4wvgZ1uQrfB0/LQa0p
 WAohrvNLUB3Q2mtnmjvMheauUtGqtT5TQIibWeeMyq/kI3aODsKtEGHDiNMAODRuznTtc1
 DbvITDN4MMggMo6NDMLFQ+JvkautJ9vh0CINd/OOhG8HE+u2tQ59Gq0xpqqjoUOfbUYaYY
 eoGSrh1PTxRakzFfn2YiQNYNSO4TUnB6QlbLQCnI3zW6g6BVObY7h5kksUGIrUCG+5iK4r
 6/JMd7Ea1SzcCBkrEykOOtFINlqperSczCIMVWeL5AGLBzOHPHbJm5Y70tV6pHr+oIL4Vr
 +5WjHjhlSFJnDQAF7A==
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I would like to echo others in thanking you, Adrian. I enjoy
experimenting with running Linux on my G3, G4, and G5 PowerPC Macs, and
this seems to only be possible because of your continued effort in
maintaining this port.

Thanks again!

On Mon, 2026-11-30 at 09:37 +0100, John Paul Adrian Glaubitz wrote:
> Hi Dan,
>=20
> On Thu, 2026-11-26 at 22:57 +0000, Dan Whitehouse wrote:
> > Before I write anything else on this subject I would like you to
> > know
> > that I=E2=80=99m extremely grateful for your efforts. I cannot possibly
> > express
> > how much I appreciate the hard work you have put in to not only the
> > PPC
> > ports, but all the work you do not only for the Debian project, but
> > also
> > free software in general.
>=20
> I really appreciate for the kind and warm words! Thanks a lot! Made
> me smile.
>=20
> > Selfishly I would like you to continue working on PPC however I=E2=80=
=99ve
> > witnessed
> > things like kvm-pr wither on the vine and seen Red Hat deprecate
> > kvm on IBM=E2=80=99s
> > PPC platforms.
>=20
> I'm certainly not going away, but I also had to vent. It just
> frustrates me that
> some IBM engineers don't seem to see the value of interacting with
> the community.
>=20
> They get people working on their platforms for free and all that the
> community
> wants in return is being able to continue running Linux distributions
> on their
> old consumer PowerPC hardware.
>=20
> > To make a long story short, speaking selfishly, I would answer your
> > question
> > with a resounding =E2=80=9CNO!=E2=80=9D. However, that doesn=E2=80=99t =
mean that I don=E2=80=99t
> > (at some level)
> > understand the challenges you face and would not understand if you
> > decided to
> > call it a day. If it=E2=80=99s not fun anymore and is more trouble than=
 its
> > worth,
> > I won=E2=80=99t begrudge you putting it to bed. I=E2=80=99ll still be a=
ppreciative
> > of all the
> > work you have done and I won=E2=80=99=E2=80=99t begrudge you spending y=
our efforts
> > on other ports.
>=20
> Don't worry. I have too much old iron lying around here that I cannot
> stop tinkering
> with. So even if IBM keeps making my life harder, I'm going to
> continue working on
> these ports.
>=20
> On the bright side, new contributors have shown up in the SPARC
> community and we
> have really made some great progress fixing many issues as can be
> seen on the
> SPARC issue tracker [1].
>=20
> I have also tried to make the PowerPC issues tracker [2] more
> popular, but it seems
> it's not so actively used by IBM engineers.
>=20
> Adrian
>=20
> > [1] https://github.com/sparclinux/issues/issues
> > [2] https://github.com/linuxppc/issues/issues

