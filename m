Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B979606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 21:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJApOEyC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpqkQ5HTsz2yRc;
	Wed, 16 Dec 2026 08:22:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::234" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797369726;
	cv=pass; b=ECNvdkjwXMpe48lZqlk7vv6J33LdTKK7xr8VRXA97e6CN5A2cqmHsZ5djMB8YVWMtt3UxWgtt2OXdk4H08Xh0kmYAJtb3oncqPj0LouUiqx5sVpXfdeabE2lGce92SMJvUqb2ujoir/iARw/D2Kk4VSQJ6NJ7eaE+xesLfa0x3PPYdteNNt6+Im5ankgvuoKp1ADisrTJmpNPnxSw78kRoIeSMIrxsOng8fDbTET7DLeCI4GtoqRDuKcBO1MT8qPV1TUf2TyBkCLWjiubSUuOlGIH3HdFyolThYcFJ7zOBMdnaz9C4KYL5jPjsg0U92LoGta8OY9ELpNshHkPM0WSg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797369726; c=relaxed/relaxed;
	bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=lVNcwNRYNDwbknrUfl3wUoaxUOn9fYoiFDig1Kzp6nWasDIzInoAqVR+2uCtj7ka0OuMTRC0V3knAgdqdUyFmKNCjEmgsvuKS+tuHo5qeTqyCFBeainu/9xQAPIXhznRDzFSXQ20hDiBAKbfR9VtwxOugwnbmlvj5rrqWZyBHwjMvs0qBouS7l0OY4Sij7lSB4D/BQw8iMMMDcVoK9rR1sipykyfNljow2Z0pKjHFn2J1u3uuidO4Lr7UkkxlnmAdE71kHFnbi7+tVDr2m+YZjLXBKpj/k7OK6ZBK30cFEFuUAAGP3orx7EgtO+dYfKJ0XhAUtEGAaTwb/lvBspA/g==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJApOEyC; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::234; helo=mail-lj1-x234.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJApOEyC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::234; helo=mail-lj1-x234.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lj1-x234.google.com (mail-lj1-x234.google.com [IPv6:2a00:1450:4864:20::234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpqkP2Ptzz2yR1
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 08:22:04 +1100 (AEDT)
Received: by mail-lj1-x234.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso12214821fa.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 13:22:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797369720; cv=none;
        d=google.com; s=arc-20260327;
        b=hXn04I7oEUWBAwdobdceNbcmd72vc//LX5SEYF5AqH3RxiyeX1ajoHmj8lSXvOOjKl
         ikAnKsgEe2rK8SYxGxwNUhOTLntjqrjDd4gqmTF3S+jgFH6kaCTGSuEG3Z7B1odvVFfk
         oqAs/fUIpKxiDI5ri+uGctnf1uolUODkLo+SmidSNVMG3/pKuHQpnXoIIFASY/2xZQ+F
         DfWF+s2oOaak2lfWLsLXiiQaO8zpxOaKkBXzEdaQwFyrMM2SnAfrH9YwoY7dQng3qnO4
         oDYkU8d2vgA+SEQ9EQ0rFF48Ucwbuw3qyvyRz5rpvQFhSwYwXU3PjuVSLJ7lXc+O7CM3
         +cQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
        fh=Yg8fwQD+xs1HzdXcLGm5u2G2k9jvHcmkOtiCSD2U//s=;
        b=ZPzzHzAIEQJI7DjQ47iNJgeXQuPBbR2eXNXXFKH5BCJf2P04j7grWzIO8YCO8msyO/
         88AbzUAuWZ0E6anRHJsAaSB6caWG5uC498NjWQEcLuc+Cyw3AaSZ9B/eobbYCG7WGyqK
         SMAG9eNeu2XdyRXWVbumWYVrCl7WNS+mCwuWF64EgnAcgEFcCdbwLFa4XwhPxi9+hBon
         KqXj+PbqeFWIMSTYAi+U5EI3NL3jztUfaXQ2/7awROdlrJpNYxWo3smUSbST7IN7tNaJ
         e89EpusD5ykFNKEt/1FdkLWkuAZDJhOLDsbeRj8EGVae8doEkQvmJhU03242MZyxIsoy
         glgQ==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797369720; x=1797974520; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
        b=JJApOEyC8y/Z1kgceLHL3j6PmVDghZuDe9xUUpuP4Yj8Z04BeKrsrODL0QsBuUijUU
         CXlCBa7gTfyCa6VF0VwRU3iXsCfS1uuC3aEfELJv0a8K5Re0//ntcefBDP0zi/VOfCES
         YFglfq9v6zCSeVQiCt6QwVjBFFs8nEMwXbkRLzWKbFvDpPZUUBqYosa/cZauME3ARAws
         gy1aGztIF2qImkDGXk+fXeiBtutR/3FERDGvIzoVQjM/OJqcCdWr5pukG/LNDw7JsX6y
         SokjF12bmIRnE2FVRB5kYYrg2gE/TQ1yK7FGIWoH0QXBUjfrviVJBt81zvA7MdbpbdO5
         2WXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369720; x=1797974520;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HbI5o9qCRcSQji/qpyfkeN0cFi+diqcbQjNPCqi68Zw=;
        b=Wx7jifZq8SbMSXg0qD9CNyUUo/tD7mrYal/J/2HuuYogAtZibUgP1CExJU77UQkrJk
         8mhhBOyM49q2A4uxithkB2P3PGk6RYZyiXet6yV+3datIzc0zen44hSKgIdm1yRrvLD1
         AYDX88uj4U2B/iW5dXx0Qh7EZDbiaMeelwOTvSaAlqkB1GkzhB5/tjzlT5FizoLfaNKu
         MjAHY1aHIVaquL9hMK9vHjYlx7CGlvChtaoql60WNnsB746MgwskPNM7L8ge+tG7lKdo
         P+7uQYYPPqDPyLtsBCSLnL0TV7oI/0fgzKW7zC8RJZ5i/ZKywlLVWOXxv4FoJEI/w6wA
         q5fA==
X-Forwarded-Encrypted: i=1; AL+hErG+bz13sajU2OljRFmjdy2fDqdRcZygIVQPdT9/gRzTJEawu4IyqJGXJyws4Tls4rSABWjNkiej0OusN0E=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHaaSUAEANuHqFeU2ZvvEeaIZ/yycxJkhmujoO86DyFYIIHWTqU
	EtNUC1ozkPvtYHbr6LL2SZ4sdReDj7sf4Xxvc/HyFu4Tdm05zetCDMIISpMl8fNqSjmW96+mJvf
	nPKEubTfXrFyVDpP4fQ+Gwg0a/k79qOU=
X-Gm-Gg: AZFdTZeqPwirvVfIcdmjmhXmWij9gQvv63eofqTKaREZZd06HF6keeau3ozPYXtPIuD
	ffM9+X35Qrri6DYcR36OWZYu2j6/8DjCMBmv81oviZ9jTwvEHtFd5JHxb9LfXAnIv35/5LBsnfx
	T2a3QsR1nrIHgVve6jabNBcr3vUT6hDNxP69s2xsCUAuU36VpVc0rXr+DOpc5bhL9T2oO2PvLZR
	tKhvKesnx3J4Hic+9+KTEY0ZauTRupW3AXv1cdjesPR9OuOAHy/q8swJ+PSBPI8PSe3iSqmA95g
	U7s6A3vsVzsCBkBwVf3roqDqgYg50yU7CBi5QNdWrbWKzoZWMGqGOid6VuKzFLGxT2F9hA/0s6e
	z4N7p6HG4ColioTGnrBNlUvUH4iwi5dPevR3I+ZEkDGy6r+oGTcsVe0JeubRXGzwWC7ktvaAFCC
	BmKToxy59NXntKfyNVyCLoDcoDh2HmHxJVup+zpxnk3dgVKxQfGKNOz2/sTZJ12/ILDyU/8Z49J
	CpJtB4ELuDgn3CvH0BodLar+bvnbJKEj5zOxLqnqe04yMS0qg3/Rnan
X-Received: by 2002:a05:651c:b10:b0:3b0:2e25:9f48 with SMTP id
 38308e7fff4ca-3ba07cd2f92mr14111fa.19.1797369720057; Tue, 15 Dec 2026
 13:22:00 -0800 (PST)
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
References: <20261119-nouveau-pmac-sleep-v1-0-360c08654a25@gmail.com> <ed2a6eeb25c0038986ef34b32067d1e64939a748.camel@maintainer.cc>
In-Reply-To: <ed2a6eeb25c0038986ef34b32067d1e64939a748.camel@maintainer.cc>
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 16:21:46 -0500
X-Gm-Features: Aa3M54qxGQ7FLCxUpuZ08Regg-Zhei9Na1PnBCSZNKb-AUaxQPhAnxOVMs5bzfo
Message-ID: <CAEdQ38GAQiw8wCyB40rJ6eFxp6=2ZqEg1d7J1urq3KBBWBw_Eg@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/nouveau/dispnv04: Support PMU sleep on the iMac G4
To: Lyude Paul <lyude.paul@maintainer.cc>
Cc: Danilo Krummrich <dakr@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Ben Skeggs <bskeggs@nvidia.com>, 
	linuxppc-dev@lists.ozlabs.org, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 4:19=E2=80=AFPM Lyude Paul <lyude.paul@maintainer.c=
c> wrote:
>
> For the whole series:
>
> Reviewed-by: Lyude Paul <lyude.paul@maintainer.cc>
>
> I can't test this locally, so I'll trust you on this one :). I need to
> figure out how we're going to get this into drm-misc-next though if
> it's got a dep on powerpc

Thanks!

It's safe to take through drm-misc-next even without the PPC fix. It's
just that suspend/resume will crash on PPC without that fix, so the
nouveau patches aren't useful in that case :)

