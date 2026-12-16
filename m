Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F82B606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed, 16 Dec 2026 04:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUOB/lmD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jq1H10W0lz30TY;
	Wed, 16 Dec 2026 15:32:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::729" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797395548;
	cv=pass; b=KzZt9MVWA9zewKFv4+8nLja20VL4EqiIjtQXahZuZbN0cjHPzFQQNJSlnmx7O2lk6aC9jU+MVcT05A+6/h2VFVyyOuqs9GKcTt/AQhA0z2+gfnEn3nrlVEpbzyYknn3qozG4tKQlHgRwBPVQ7okNwKocpu0VNtf22xl0AaV3jrXyqjxRRzmuqRwdZ/q/UJ+HsxTIquBljagPtgmFmUrpdDS6KqhZh7zUyG32DcX1Dip+RpDo1Yu0eTA4rf01RQ4bqNoZ6Sh9vjUrm5SUOMTm19M/v2PeKBQEZigvV8VAc369x1G72whIIfgdRxj9IGvn4khSfExabZzFEHYGITuCYg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797395548; c=relaxed/relaxed;
	bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=cJvMazDncmaHJslxMS/XZ2rmHqbcZupgf6Ac+r/y/is5jxV6hmBDgMckoOIL4zoAnB+/D+9eeUuGHAKJgQJ1+0gwQH3zMIF8EIaL2a9SyK1lLz5tQHI6jdaXNwENpkkSdN7RcofC7vMqDDlK642FRoftNafoWV/i3kGx/Tt1VhnqBQehgthXWht2IIJDn33ZrgylbZ0dHfEdLi6x9cYK5tMud/BAZwYRDYm/fsyLBiAAuzyUIWJUL4gunJJEc/9EBX/PRA4uZEhaKq9GkcxuzSAb6Hh1mREyQ1/W/c5t0C4Xx698JguKRPErQpkJriwtNYvoJOxDJntgCWwNLrYEIw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUOB/lmD; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::729; helo=mail-qk1-x729.google.com; envelope-from=jcmvbkbc@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUOB/lmD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::729; helo=mail-qk1-x729.google.com; envelope-from=jcmvbkbc@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-qk1-x729.google.com (mail-qk1-x729.google.com [IPv6:2607:f8b0:4864:20::729])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jq1Gz4GKrz30Qv
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 15:32:26 +1100 (AEDT)
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-94b0361b7cfso143198785a.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 20:32:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797395544; cv=none;
        d=google.com; s=arc-20260327;
        b=eYdKmQ5KPx1pU+54KKgHrkAoFxNJhDKRj2IFFu/P0cWp/rJnn2PQkWcVnZzieLdrkL
         eP4h8xj9xA/s9YpygkSdSyIvaPGBaSAri+2Is1DYum8O2EJWI2ApmuOQCR3hMcoshKEc
         BwAwj5Xdr/DPmBRtE7OBMJnzwl5kvVgaVrSl7+qEsCYsLMLEuQNoxHjMyCPwX6JIJeNG
         JGUwAja04rfLSFvO4HOpNLVcIZdxA/ngioBlFrHOk5k1apKNaJDuymqJaH+TPX9n/O1F
         cVpAp/AiQVJTPcEJNdgCs0mcvxLMCrPAT/5YDrsdyZMIWMnkcY2NqhGZFzcPhSpKBVj3
         e+sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        fh=KFeDjCrZ1e39yi5QmLqrigOAJYsDa/s454jPF24+CmA=;
        b=XzyoaAZUtPPRoz0NUujb0eqslQ6d91Zb68Ic/4GQdBw+sGFzwQtWC9CCkPjhjn7Hq2
         K0IHxmohaQyverixjWDLG3XfAgoqELhiSh1IYxP4nluy/gwMDzFQhnr2ppXkzBCFExob
         28I9ciglCnd7KPtgsGVfsqc9hqCMfhcsM4dvXzwU2yO0I9dO3oGd5ZEcn9t50L++jrBS
         83bN0WScd/buOlbMUBpcnRLXpfclbCrfRJ4SGx0bZ4jHPn+t9+QfAnJsGyLzLtBgid+z
         nr3zb0YP6cDnZg8kSYjV+1VU92xgo/vZurVBtUJVZcQfVLM5OqJ6dtIGjS+JqEktI8bE
         idrQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395544; x=1798000344; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=yUOB/lmDjryWn7Njs+J0kfpgV4G4GLFoRBPYhvS8G+JM2+2ESYaksSmHYA3Y6o4vpP
         RSs2JM6NWD+NUxaJamVhWz42KGbBQcoW/EHlwxJlIq9XrwkAb4u3nBUf2Ee+9BiWB8PU
         l1Ylh4hu7IVmxo47Ls4IKpmZLusB5ZNpU3vCxCxApG8dfulWk/Ivs91osDtNSeC06eFL
         RpmtfJ4MtDxhFoFCCvAeal/o9E4SfWKTLuASt79eKlTj46WEjJIWlc/B/GWxOQlzoeOQ
         moHC4xIBnJbYEkQpXkt7K4iyqNMM6Dgkixz63CpgeXWa4USCo536UGP5NFMexX+m1V7+
         IU4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395544; x=1798000344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=Xs4oOjgdSmfBa8/szFKrR3Jmqcx+rItINbfm+gkQO1HALHY78zeC0Ao9yFpy0mH/x7
         ypVLGZD8kiMId9qktm6xmrL4f0AhOS/ZtzSHIfHcml7Oo/btoUf4fpJzLtbm8TCrTI7m
         BT7Xyt+om04G3thsW3KuzTEMWEkSM0JB6w8e9ghUUxtXsno2/9u+/kEJKCTc1ie0km3c
         RcWrGDwgETW5+WyihiltHb3NlPiuwzTGWuS6DWA7xZK9Kohvp8FxSc64WM9WCG7oCjNp
         mhqcGAq6oTaRbkOdPDKTyFGed88EMQW7jiOS7qy3jQvb1vqel1Mv8HT6oZEK2pBEi82K
         QMng==
X-Forwarded-Encrypted: i=1; AL+hErFYwbRaUD9onmcDVfinLYXYZraiWDLBj53hoKnBjD58XpalGLtJnjDOcobs6wPpIR2uEhkMRFbEakc4UBY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGF9h7aocoQZsMKAlbLF72LAaCzVxrWRPyx/Noszga8uiVHwacR
	kN2FtyyK69Z0BoTiYABhog9t88XZIT7RAildwE3n52n8T8Rvlce/wq2nkcQEVNlExDQzQek6GhP
	em4FxFGZ9as70iyS68tjSym9a79/QzvY=
X-Gm-Gg: AZFdTZesl8/oqJaOTC9K5wE4wW1BsRBsusrqMMGsc7SkP/U5UuuLuMUOn6mC4rlizND
	96/up1HU4QLM4mXC+DYSRYEOjocGAIt5P8jsjilR4yWgVs25NaG/lYfdtAC7pqUJfkrVcUD6gG0
	K8N9s4hXL4WpJWdP6oo7+h/qXfzGVsJe8QVKfU8QgX/lJDJpduTkYsDTJHWo9pQX0AVuaZbnTDs
	gOGvHksq2IsLkvKYGZgY4TqwMAz6gZP47juJQWjn24WBAaXEn+6UngjVv5xynI/VIGNxbK5ZW/9
	9eZNBLEMn62EitI0LKtq/X8VNC1TViKbMbgMwfc5RjLS7YHpZpfMWal2PSBAmLviWGICLPKD6Ej
	f3bvbv9jTvdCohWFGsSelsSM2Ld/2z9Xa3K/mk8tJTXpNb4f2WfTeQ2cEPPzur6VxS9o14ZDXp2
	R0NqdUg/FU1hLPm6b/AepmAHHaPFASbJp+S3bn9VzYWlIJYoT9vV0b0NIYUEiOuE72Q5ajggVcQ
	XLH
X-Received: by 2002:a05:620a:4555:b0:93f:309a:ba5 with SMTP id
 af79cd13be357-94d4924aae6mr293779585a.47.1797395543612; Tue, 15 Dec 2026
 20:32:23 -0800 (PST)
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
References: <20261215230446.22864-1-deller@kernel.org> <20261215230446.22864-2-deller@kernel.org>
In-Reply-To: <20261215230446.22864-2-deller@kernel.org>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Tue, 15 Dec 2026 20:32:12 -0800
X-Gm-Features: Aa3M54opUf-hyIXmyc4DR-HJ4kkNgukHaa3crb2MZy25ESURkyH8qGZxXGTV4_8
Message-ID: <CAMo8BfJ7AO9JYe3uG+D1tSebuq5TSd7jCytH39fkSzvvROOoKA@mail.gmail.com>
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
To: Helge Deller <deller@kernel.org>
Cc: linux-kernel@vger.kernel.org, deller@gmx.de, Arnd Bergmann <arnd@arndb.de>, 
	TAKANO Mitsuhiro <takano32@gmail.com>, Andreas Schwab <schwab@linux-m68k.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, 
	sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 3:04=E2=80=AFPM Helge Deller <deller@kernel.org> wr=
ote:
>
> From: Helge Deller <deller@gmx.de>
>
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
>
> This is wrong and does not reflect the reality.
> Every big endian architecture in the tree has an own copy of this struct =
and
> stores the 64-bit value at the correct place, which is that the higher ha=
lf is
> stored first at the lower address.
>
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so tha=
t
> upcoming patches can drop the architecture-specific headers and switch to=
 this
> generic header instead.
>
> Note that this patch does not affect 64-bit architectures since they cont=
inue
> to use the 64-bit "long" entries.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)

Reviewed-by: Max Filippov <jcmvbkbc@gmail.com>

--=20
Thanks.
-- Max

