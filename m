Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADE6606A325
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 09:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvwWzMzO
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdwCv3C0jz3bld;
	Tue, 01 Dec 2026 20:13:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::102c" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796116395;
	cv=pass; b=a9hKSCCQRsqhEcaDwNKRs0qYqOn4unKxGKJWQjEB/mjzA/NpkrBXsTbNMt8fOJcdaP65dJa7qVwuy6Ksw3S3kAJ2Tbb3yrAm6cn8LzrNKF69fPHr5qsLqydEbIJ3IC2zKrK8YYwlqMCRJ1+qqkK1TdQSm4O1k6R/pR+TYtjd+CwM5C2wFP8x2sn3GW4f6zRNNLZWnWGBB6EiE4oWjubj6V7X1VzfweUH3HKMVEN6LXrXj4LyWDPhvjmzKz2RkBFB0I4Q3fx7E2f6pSl8so/qqgDz4zzZtCZZCvo/JoD3F/HruWWe+pGSJYi9NGGQ1b0L9luEDQIscbnPTWIcvknOsA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796116395; c=relaxed/relaxed;
	bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=MbQC/yu+SATw4XWmeqCqz0jWxa9H/PFsV/+vc2ZE1NqtUcZamRVQ+66uoiIzRZ7H6rrC93KhqopESugLCfffbyCmarD+3yDHIuCgQKZh18BTQ3LWey9GYsN15iW9WQ6e2djFHw6+XEsbROeWzpIDKIJ52G1w0l39Cj7NXsnJXXUQso9WMfDn0nEZEQ4E4Pp3tx/e7FVDrHqL3z390/cQkuYRfn5ujL7SnBd7kNlur0OQM5Rl6OD1EGfkpVh999IF1mOYu7Vy4LaAQAolnqDQlgdfd3Pw3ABRsLunF5PUcRRjAMGiTDWl85vpMHjuOn/G2wtymkRq65+sSwTe9y0vPg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvwWzMzO; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=naranjo.manuel@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvwWzMzO;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102c; helo=mail-pj1-x102c.google.com; envelope-from=naranjo.manuel@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102c.google.com (mail-pj1-x102c.google.com [IPv6:2607:f8b0:4864:20::102c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdwCt0zgtz30Vv
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 20:13:13 +1100 (AEDT)
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so7372927a91.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 01:13:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116391; cv=none;
        d=google.com; s=arc-20260327;
        b=iq7nOi8PBGFAlkkmmWEdzp7JjFtpPupC4kd0qhc2Gd68DkaFq4w9xiTeEZ38MR+/Aq
         FCjP3P2QevluOMD9Y+7xTrnNGofgJWO1qdRiziHxFqI8rwlfM8WUjDuqPTqg0PhnyWQc
         wrck+pdSiXB/MF9suYpdy2cFb/8LzKff1DmM1s1l8z58PkvXwFfQdJMSShfpdIh4BImu
         D5hmwzcRckRNZtFXZPSXRiV9c3iKjnTTQmUIx+jaw0HiqT6SthGCdPVqJogq7gPNiHQT
         R3NNDbzo8Q2kvwrPgjmWxa/WYQ1KSIRQuzPp4yHMQJkXWMJ1mvh+np+eUfaXxNKvE7mL
         RsdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        fh=jQugMSGYZFYhCBXzhXET4MlpQUe9JT6Coi2CfbdG/4A=;
        b=V7qiyaybMrKz69s068NUV1/8+Uzqfc59bjw0kK4QXifketbrmwE9mIVXCJ+FgCEymK
         ctpikS026CkonErqZJTFMpD0tocS36ExiIaPek76KEhI0izdTlgRSr3m81E0GbMiNaSX
         YeZ+jZssKC4uyV1K/7PtLSj335b2olh/pQX3C+wgsbsYgp+nH0g79bhUVK6QFsh2e8Ow
         AzjcsV5c6RWzFOFSuGZmkNMoROEvZux6mA4mhnlok3mfJPo9rM9OYl5PukPHfy9ysPbb
         s5kVVd/bLIZteB2C5hChiEjoLU6Vviu5LKsnfVDKB1pUSIQiHa1LqUAU4PZ/cRCNC7Ka
         uZyA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116391; x=1796721191; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=tvwWzMzOg84ltC/T5bFKllmUNX6NlvxKMX7+PcPRL0hCBQQ+oEs4uB985X48DLQQJd
         yu2pqoFV05Xmoc7Kvwxp1+QgCYr7kIxDoD6ZRO59+NUFw7FS6+RYxdgx42W0MHYRn46j
         MFiVJzPUfXtZo5k8Ywe1MZ2v9KJnoB9r0kTZJoX3ln/pfwZux72nPdEFSBfYVqsA9SKF
         n6pgRH5lFjrjoUFMI5VkW9yol5dprzybPraMXD/0pSoQwgK0fYybeB0svGm26KVt217l
         o5r1IwSemhgXrkZS/wFfcUUKYaLkaG6m1ESCCuIHw7i4qJS5fKZWkTo3tRLbu+DjrpwU
         oJ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116391; x=1796721191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f80kIym3XuXHX281ynBJRqwN5Q/kNsbATAYZvMBA2mo=;
        b=B1ELLXG9vjGlPgzeVjHGP9XS4GboHCi53HXU2rZjeTEZFLZkOuo0AcGQ2ISxCYhUiu
         ujp4PNwfmqAujFLNGJ+zX6tC1dFAONPgscm892zbAQSDK892+EariTrUw6ClvssFPjxT
         kFrW0IqWODeb6BHyZxh1JVe+HsqF6Lg/08T0uCsrsrrIB2rCcosw8jbztwShrPvwUcES
         iI9rzj9TYG007HGDkP11alMN8f6cTyipn9iYtVoGlcUnUdaKqyNWd+yHfXhsHXYRrfsN
         kzDaWy90ylyy0O9McXsrs6/wfDu81qn9BTmHdF9BBVYW2iTM15dhhMEY0H4mDJZHpXI0
         s42Q==
X-Forwarded-Encrypted: i=1; AL+hErG6Qf7lC5r+9MbiGVOMyxu/4OfDGtvoSF+DJ+thY7FeHF7tQO6D9eWzrHyWYfbLuLXBdNZYi7rGDOYDAHw=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+ER+JtC0Ju8T+CqBXxcqry5P7EkTbhs1zn6vJMh9R7rN4WnZ0c
	ih9bllAqXrj1kcLDEejh1cF6hV8Rk2/EgpzLGxErQAq50KPgUgB9uTni9HQGY68yE6K98/vXv+S
	VcRxAnQqamkEpERe41jfYXYTwu5gKVm8=
X-Gm-Gg: AZFdTZcPviRmAmXvdk+LiPIsE1NR4KSBKvf9LgBNgYtBMNc41XDM0+qUVulixSQ37W7
	5XA9JbHmfaicKDyO/6FWuJroihw98i1E50mqJEhroViF0mdas6IWVI6OhIaChu63epsxZ6Y7Ba3
	HxKxdNJ6K11DJe736UsclNPBq6hGpVVBNOPod44l+UnXXFadD4WZBMIoW43aspzdxjXEJnvJxIs
	QfYd4feB5IAI/msltwUDrkXyyf3qB1cLnPExEpGnjhlYXR7OOD6uLWVJ8QfZiqQLEhHR0hvZxPm
	+cXPknYkwZCz2DoIBHCwZFMDonjB3zCOcIdqdkMC+6UG22xUF8NhJCy49lLazoI7BkFu/1I0LAi
	a1+yKu3HjXzbQ3Im8iQhXHlzgXeUGAwM=
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id
 98e67ed59e1d1-3b41c9e45c3mr37601561a91.28.1796116390618; Tue, 01 Dec 2026
 01:13:10 -0800 (PST)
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
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
 <aw1NUZlvl3cQdsfJ@hovoldconsulting.com> <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>
 <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
In-Reply-To: <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
From: Manuel <naranjo.manuel@gmail.com>
Date: Tue, 1 Dec 2026 10:12:33 +0100
X-Gm-Features: Aa3M54qumt-EW1WNVZXqsS8nU0p-Apxq9Wq_P7lSaQh43XEktWOM_bcYVpvgeok
Message-ID: <CAE+Q+ymwXKYNUF+=Ca5wLmzuP3morC1y0scrpGY2CRgZmnuQFg@mail.gmail.com>
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Kosina <jikos@kernel.org>, 
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alright up to you. We can ignore the entire list of changes then

Manuel

-----------------------------
Naranjo, Manuel Francisco



On Tue, Dec 1, 2026 at 10:09=E2=80=AFAM Johan Hovold <johan@kernel.org> wro=
te:
>
> On Mon, Nov 30, 2026 at 11:44:21AM +0100, Manuel wrote:
>
> > Because I was part of the company back then and it wasn't a sales succe=
ss,
> > it was used pretty much by us and a few other people who were not reall=
y
> > Linux people.
> >
> > I'm fine with it staying in the kernel as long as it doesn't create any
> > maintenance work for you.
>
> Ok, thanks for the details. I think we can keep it for now, but it's
> good to know this in case anything changes.
>
> Johan

