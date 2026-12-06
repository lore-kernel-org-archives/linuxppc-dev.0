Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505C2606A321
	for <linuxppc-dev@archiver.kernel.org>; Sun,  6 Dec 2026 13:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX9G8jBp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jj55G4v20z2y7p;
	Mon, 07 Dec 2026 00:03:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::932" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796517556;
	cv=pass; b=DTODG8a9LO6tufTXd5m+dzrecCe37Vx/vT9FF3H2SF3gPstR1jiTtgrPaa5lUVMVv6DW3xNkx9v2T8j0zGDl3meP3YdTZO6RoOwXy8FiNROzX7RqR9hXIbm6VhKo8WvnMqW2QrwzfbHgiKK56p6oTtxPVO/Lav86CBBZXPLSTngB3bh+b1B/ilLGTvGOiRqvnyrzq46OQFgmHgmd44E12HEU3j5QRHiPiz95BofHWxoXth123kiXR2QDdysvOFylg8BX3g8zhgtr1NmXf9wg7U6tknS+nxkyYeYT8p/ELgEfZe1u1P9tTiqjpHpivBs+BqafSsh8HkB3m/l2isKNUQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796517556; c=relaxed/relaxed;
	bh=rxdDa19OqdTLQIG6MFrGYeSJcyYenPhJsy+A3zY6ZTY=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Cc:Content-Type; b=UADdPkxgZhUBZHoq73ALC6wKGXR/7UxIa1CqnKgDaDsqQyav9B169BcPj6gHxt0VOxfIBYivoLkE+7Nt/ZWKZ6RmIdrfXkmQWuPX8M3JUTjpeyp8hzCYAq8fAL4jXjWmVWfv41mN4DB3T3ShiOSHARCNuhLBCHVsCq9Y353ylf7jwtXYfqFNB3JvW7b6q5HV5OjilKDcfCueBuM2Z8OHsP6jsIIL1Z2/Xhq7vCfwK++OxTbX+NPG/lzue3dsKi0Fz5g08wuz8jPVFyJQ3aLMd0yilLvtdVnx1JHocX/wUEuJrhxg1HVzHa/lwQFwJGRdhpIX3BE8uV1leyD9UDxU5A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX9G8jBp; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::932; helo=mail-ua1-x932.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX9G8jBp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::932; helo=mail-ua1-x932.google.com; envelope-from=janntasticmug@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ua1-x932.google.com (mail-ua1-x932.google.com [IPv6:2607:f8b0:4864:20::932])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhmZV2pPsz2y8m
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 06 Dec 2026 11:39:13 +1100 (AEDT)
Received: by mail-ua1-x932.google.com with SMTP id a1e0cc1a2514c-990703f817fso1167389241.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 16:39:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796517550; cv=none;
        d=google.com; s=arc-20260327;
        b=mgD/XOMHrftZZcNDDe9oQLZIPGFSF3rO0XzIU5h5P7M2rgLLiYWONstFMxzE0DtMeO
         wS7wZEUk+T6gERNDKAKNYN+i6pFilQyGoTWYm9u5C/rZT/87OBHqLvHp45gj7SgtfPMX
         I5lahbcy4S2BdFtFTyQWSd9nqczI8uBwsgrzsSk9OP9uAi9DEa/VmY4waDSLiCqEkU/8
         4ypUG/h+WQDHNJLAZHa9avQ1YxMX/4ARD4r8WT0FdJVlHuZFJtHJSgaFs9eBcgyujDRM
         UhsH+l5rsy/+RLnjxs4vo1ezWaW4/tF7UJqmKL6oykcLhJu4IBLA7e+B+wFHQbzRQ42c
         1R/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rxdDa19OqdTLQIG6MFrGYeSJcyYenPhJsy+A3zY6ZTY=;
        fh=gdCSH7XKjNuUqmv9D0jxEJpFCALcKsjPPSIbf71qBVA=;
        b=SxefA2gI1TfpNLgREzjSCqZPGiFghqMPvKOkieebl26zJ4i73wQXzJvrh2jjvXAU1O
         J+GilTp4CzZw69U6MGIaerT6gjB4yqQno8idIwxlLBrIsW+i3Es0nz7NoEKu/23L7GNc
         CIffcpWboN3N02cFdIX5puZ177IBxnRX9B2Uhbe+FW8I/3mkqZCupaS5Kl6CcdvvCAk7
         dfhnqfLPJJnEC8VFnuVQzCakVxtlz6CohuFblhRbnN6LvGbYjjU+YIBqndeX78UCdkmi
         ES/CD8KB0ScBLhXB6k22tl/+KlVzxD6m8HV+bIwSAEVrjLeEV2ofHuD4blZCTalwP5GC
         4vSA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517550; x=1797122350; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxdDa19OqdTLQIG6MFrGYeSJcyYenPhJsy+A3zY6ZTY=;
        b=fX9G8jBpROD+7eXc2c3p6JFnbn349pDqJ+nNhOeJGrkSq/d+/iXyNfVwm+LAXSykn3
         YsqqpUYOp4+1S2BKUXAaKt/t7YBi1x7IEXmUlQlY3CH7+PFLj88KWdAm3olfAV8Mo6oV
         K5Megmb+y+2SzTFd6IoJX5R4Au9pOFUDyvgloRb7X2VQ22jWV4UR+sbmCx7FqyWdRNdK
         hrluRwhfdXIvONw606A8H1gs4G3aTxaWfvuBzrL/GGuH+DnLjHX5Du/2O2vrPdF+1rr2
         srGvMXGDfEuIMk0Yepy/+Xkx3pOg1YsNby6qdswPucGijt9JH/f1NBbzd8+z6wnVNYFs
         7C6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517550; x=1797122350;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rxdDa19OqdTLQIG6MFrGYeSJcyYenPhJsy+A3zY6ZTY=;
        b=PMjUZctv0IeVhGqPVK38Q2VJnNjt2c6Pve4jZOFFh/hZaUR8KVOJbKPk6cPLQVVosl
         p1mvruIzmrOl2Nc9fiKtddA8SyhtA3t85VI7ZP8caz4mPA7H8Hn/yzQom/EGeRcSgDAv
         j49ZDXBWWYeAL0xDCWd82Qvq5asA9axMSEjXI5Fxq+1UPOX6YXJslDSvoxTFZszHbePo
         HzhlsQz0tciC1nuVG6EvnXjVwPyxyPoBADrcRur/PM8RSyBGY84aTmj/w/iv7qfS5tuy
         aBQkX0ymiAURG2P6jLVPNW2Zqbe0cPjSGNkRoshD3K9oBaeZknw/LFob0j3cW/mMG3HH
         fMOA==
X-Gm-Message-State: AB4q+uF5IjTRBTZNYhZf5nRWi975Z+gfn+i3Igd5cYakUWXJXpyE0z5/
	mO6vC+J25MFn8eMqiAHPYU4lDKu1ub062B577WprzLMEls3CnYWj7aakJgVB/0du7FP0eEiR/xp
	w+U57us233OtR5RhmsnA0Sw6vj17T6lQxaQ==
X-Gm-Gg: AZFdTZcZHxIDQw8Q8h/QYeGgtJgeqCG1+J5XUYz1p3km+oNj0eZ1XwQjzSZnmMaD1ER
	ZbnWEccLQ0VazV/DLzEwXTyCvcQtwZJa/3u6rqAx5BfkUs8gcxaU/v1kesf4zQB3jyKBUdGqrns
	d5yeffTb+yI5KC5FGKzr9004H05fonRj4n05aBSqxFrdi43Cu0HpTwU7x6u/aHwpObLrlO7As1b
	gXHuVderum57C5BxX0jyK5nmmMSa1RINEHVIRM3bz58o4ZPp4AYQS7CzUDQlxujhK6ivVhFEmdj
	UPS3FYAhOfSG1bQDJb1+XPJ2nW84K3WlHD3+YyrmeGJdzlP691RNX0BgathRdd1XySy1XHiCBVj
	jpNCBnvczXsb2tCjZVmuErKCKmMluPfkrAWOyCyg5HJeAEypXfg==
X-Received: by 2002:a05:6122:5309:b0:5f0:340b:a282 with SMTP id
 71dfb90a1353d-5f0340ba666mr515436e0c.19.1796517550004; Sat, 05 Dec 2026
 16:39:10 -0800 (PST)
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
From: Jann Goldberg <janntasticmug@gmail.com>
Date: Sat, 5 Dec 2026 18:38:59 -0600
X-Gm-Features: Aa3M54ruuCcSjss7Un9CXoC8H7aQ7vjH5ID1Y6LJj3GJ89GkCsQMtMfe11MU_dQ
Message-ID: <CAE4y3e+qSEntDi4ZbOfbyBdfDdwiVnKSwn5EQ+TVCqCAra6dPw@mail.gmail.com>
Subject: Power Macintosh 9500 Regression.
To: linuxppc-dev@lists.ozlabs.org
Cc: christophe.leroy@csgroup.eu, fthain@linux-m68k.org
Content-Type: multipart/alternative; boundary="000000000000669de50661ec5646"
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000669de50661ec5646
Content-Type: text/plain; charset="UTF-8"

Hi, I have tested kernels that range from 6.18-7.3 on my old Macs. My Beige
G3 works fine with BootX and gets all the way to the shell. My 9500 gets a
hard lock not responding to reset or NMI at Preparing BAT. Most likely down
to MMU. I am having trouble figuring this issue out.

--000000000000669de50661ec5646
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi, I have tested kernels that range from 6.18-7.3 on my o=
ld Macs. My Beige G3 works fine with BootX and gets all the way to the shel=
l. My 9500 gets a hard lock not responding to reset or NMI at Preparing BAT=
. Most likely down to MMU. I am having trouble figuring this issue out.</di=
v>

--000000000000669de50661ec5646--

