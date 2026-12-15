Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6792606A322
	for <linuxppc-dev@archiver.kernel.org>; Tue, 15 Dec 2026 17:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i7DyBsJz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpl8B5qx1z3c2h;
	Wed, 16 Dec 2026 04:55:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797357338;
	cv=none; b=EcB/Ms9OoTgVb5SQLqCZh1Khgs/Ogw9QASoZKUyPDScjrG+yw49//6CM8e8Ymyk36k6BB6pEFLPLMMAFOR4M9nKlx+CG6L15OhPvZccwP6uUY+lLlVW2wzFYobMDy+0Q4zMXoBicyhca+gdEwFp98eNVIMc1no//PBxhXV4S6lPvCEYuBnWo82sr91yAZ0kGhvv3XMCOvufLAB07nngGquoGNSfy8a5Pu1DgUeRtf1jX3IgUp1WbCAqE8kUnzlCnONXnQzr1cmGxemSsFP9GGx3Q3DBpPneaL+E6zgHOqvf8g7/fSiTQNOLlRC6FyI68rudm06QA0ReeIJPOviql1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797357338; c=relaxed/relaxed;
	bh=uZHWxrPtq934kYVuKPBsYHH634qCMK+a1RztJqmDFyo=;
	h=Date:From:To:Cc:Subject:Message-Id:In-Reply-To:References:
	 Mime-Version:Content-Type; b=n4M2a/mEJZ8wmHV2lFVwADr5tCKZlWsTUhTWmNNvnjzUl5M+mJt9KG3A/Ss30JdmnwKKVX3mIxNHGbh+GXKJ1DOkdczoUfYfVGOi5GWzmCQOZAGcFHkuMSbwyglBCPukX7uFeAKLtxDm5hoKYiBbz65XtoQTti9qn10celb9gZkOo+UTy9nNFdeq9KubAsHODFqjOD1ZrNIb0/lMMaTUkVTHEI3QrHItcnQR2OAWVwVbe+ylfpMWMKn8yByqJkuQceFKOrtUqeunLxw+948/5dQesxj55riy7jQkcfnJ9DohTdcFZlLCpMxkjEYMSsbJI2cQyAs/0obJDmsUwmRyUQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org; dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i7DyBsJz; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org) smtp.mailfrom=linux-foundation.org
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=i7DyBsJz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux-foundation.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=akpm@linux-foundation.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpl892vjQz3c1C
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 16 Dec 2026 04:55:36 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CB2F5450BD;
	Tue, 15 Dec 2026 17:55:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7E91F00936;
	Tue, 15 Dec 2026 17:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797357331;
	bh=uZHWxrPtq934kYVuKPBsYHH634qCMK+a1RztJqmDFyo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=i7DyBsJzbOvmQoK2kT5ub69vCACz3oY5H/Swp1+Kf4QAAOVRb3DMFXJgkjCuhEZyS
	 YFYjDfDWmr9SUN4gMCXiKtDJYV9Jd0V2pQOVqDfLgDS8ialn2uJlIw61yxEjE9QGQb
	 t3pRJopFPNWqOucpZNFW55UAzhOOE0G64zIDMVaA=
Date: Tue, 15 Dec 2026 09:55:30 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Cc: Muchun Song <muchun.song@linux.dev>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, Shrikanth Hegde
 <sshegde@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org, Donet Tom
 <donettom@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, stable@vger.kernel.org
Subject: Re: [PATCH] powerpc/mm/radix: map only the requested vmemmap range
 with base pages
Message-Id: <20261215095530.6c3d5868f92710a27827e1a5@linux-foundation.org>
In-Reply-To: <ld5qua2h.ritesh.list@gmail.com>
References: <cb2f9b2d852843179a1abcf644a6caa2.1@linux-foundation.org>
	<mrq8tr0b.ritesh.list@gmail.com>
	<BE6E9BB1-3A0D-45CB-898E-5E670A4430B0@linux.dev>
	<ld5qua2h.ritesh.list@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 15:42:22 +0530 Ritesh Harjani (IBM) <ritesh.list@gmail.com> wrote:

> @Andrew,
> If you prefer me to take the current change and propose a v2 as per
> my/Sashiko's above suggestion - I could do that as well. I would like to
> retain you as the author. Let me know if that works for you.

Go for it - treat that patch as a bug report.

