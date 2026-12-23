Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81E5606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed, 23 Dec 2026 04:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAYqY3f6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvKTW3LVnz30VT;
	Wed, 23 Dec 2026 15:56:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798001791;
	cv=none; b=BhEWG2Lt43h3+34mM2sLCGPIDC/6zmSRbQbklXqC9aKeVfs6eyGDwVk/ARVtX/mDOKM+q7z2uUNmlEVCxJl5teLx9CaZH7y8W7M6Nw32CuhlL3iTmpWSXoOzyysOgV9gEk4POg9TA8RGv9E7BAH9A9YhyMyanBlCLe8cpI+1RRcB8dXYNmKbbLnOVSZhbDneYHHOo0RxZZhzU3y4vL6LOUJKFLscDBj7vJsERyHxVPxMAjQgqlQZfngZKI5s0hLDa9Ale6bkCXR7N+PMyN+Y1p5fjKqUTEIRLqEAdaOBNaHw97HQ3Nl1GhHAGvuVdzvdXUaVxcHLqWVr8eyottn4uw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798001791; c=relaxed/relaxed;
	bh=ns2HvBAoj7ARzAKi6n+FQ2JgY+LcHeJFBS9gvqh3g+w=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=EdSOUzj2STXGShgO7/WDpPK8Jeb2AepRjwchUnq9JA8H5eaavNkOyM+qgl46T/2OBJWyhQlx7CrZkJifZaxbAhViqvao1NwFusDgyr9AS1nEihG3lq8kg58dFRvn+OhnQWaavTtezomv1alA8o3tUmlyi+ia/tmSrz86GIhg7v++4Rwb7IBRqEAedKk95cHDB+4QyMDlCWm0zNXPJWlK/sOOorxpv3lkP3sLytARBtDv2TpnSU4j9w6RWRidIZD9p0enbvi2pQ5xH4FnRLkapxpzf9UXOYBSKTvrorP2EJOtgPWVV3ctg09xBhN+3IfWF73xv23pIIU4uy5uHdznWQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAYqY3f6; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EAYqY3f6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com; envelope-from=mkchauras@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com [IPv6:2607:f8b0:4864:20::632])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvKTV19jlz30VQ
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 23 Dec 2026 15:56:29 +1100 (AEDT)
Received: by mail-pl1-x632.google.com with SMTP id d9443c01a7336-2f76bb5e893so10679985ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 20:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798001786; x=1798606586; darn=lists.ozlabs.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ns2HvBAoj7ARzAKi6n+FQ2JgY+LcHeJFBS9gvqh3g+w=;
        b=EAYqY3f6B5TN1Wt8k5LF22pnolxYmWZqgN0rQtQUCOX+i4+Hw+Pa3/VW/iJx3d1AVw
         vE1DqQGRwMel00z3gNyOUEjJf7WdEaPaOBj7LrqylOg04IbFS49C0u+Gr+/tFkz7vKmx
         X0ycY2tPdbPjF+oJIXQerxJivP5YQH7n0pR6UPtLE4AClId8mRn0lud6sjU8KdGkidbk
         z1nUxDNb9mZD/BvPkZcENlq76ZP3gcvIBk8gAUEGb4pfAYMu+ss7w5a2j5q2Fu2+9/m1
         ebAcjcZ1AYv1FKXW+1qUxZe7q0dE0DphSB8PqbARpuX/KH9XDNcz7fUTl+KDuUUAAa6I
         5S+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798001786; x=1798606586;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ns2HvBAoj7ARzAKi6n+FQ2JgY+LcHeJFBS9gvqh3g+w=;
        b=ocgnC70cmI4GXJHyk3FTd00/wUXvoutgXonjLoTC5t1JLE8qSQghrXPy1TZV177Iui
         gbxXiHSq09L9JvU1P77jhkg+MexOK0PKJwQwBTpDtR+SMtWmI7x7cEG7AYDRRduStMiK
         l10ZwfuKs0wsbpY5O4CJa4+acmIJiEe3vFzn3LjKFEYd+HjCOdss5T5RTfXB4xbvlN4b
         tyOCY62TAaexxRnQKKIQOYzncu0CfCUmwvZNI643DqyvnMbBjaxQicpfmAdw+Kik8aC0
         OKrjjDXqQqU7tWm//JTYfWJtRzEJSdVLy7JwJwBIPdq1RbJ/ZV91QDWCSQ9WXEzGiIpT
         9hPA==
X-Forwarded-Encrypted: i=1; AL+hErGX7+N6m+UbPiQPhvsObjn7c8Dp39zP9Xut225FwESCBcsFoPUB6URvAXTBDMDXC6L/ptA3Rus2IHoQ8vg=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGg3VcabJOepRhxUkiEm641VdHsMqn4HULmwS5NCBGcoYPCB67z
	+Qm+doFct2IujrQNVll6mU1iJGw+VcjgRYSdFstxKaVyPGQcT96Er+49
X-Gm-Gg: AZFdTZfNc4yO0pRRFfxDFClm8XRtax8jSFX7K2/AyIUNAs+0feXvWBeGrTViyxPbr1k
	9ptsiyecQDoKbKXnmGFh1+bB5fYim9pHukmtMj/1RyUCjIwYkd2alr+RAmQpAgmpgVdoAErPu2Q
	ZfspqvMIp1PsDY0C+6QggKgwRLux+H8JiZpX4iG6hbuJY6OJLNNys3mvxB0Z9pFVOboLcEcrj4V
	a19x4hSCNccdto41sL9tgwwk1TE6faBySomPeEVoWY20hnpM7O7LbsWmJm8f5MDscB0VQDOTl1a
	LPUAl0zVNtAmklmqVuBb53OjavJxJpOtdwv3az9efgqSp/WtaUcQOl2l39qjxg/Ow85shvdwWWx
	vqpIGYN6DOSA5MoCeBm/b5R9UhxGJqYEMmSqGntjWCxh0Kw+q9KNwNyHvpRngsCcD7FnfR0R6rH
	7eb8RzTshXl+WabGL51WLiMkkUSOCGPBfdQxax6tEAKGRsOpSiVL3f6mAVMD4pG7F190g4uU/+c
	m9Ee3DwMLNzZApttUDgOhv96U1Z5UuhAXrFed6i4NnRz1Ddls4ugezJqOBbn+UIRntQRzcpSGx3
	FFIcu7hex65eQUoGOA08uzrol26ZPMaqlKrUDQOa60IKAyKx523aAJVyWsruHKDWa8L5o2MU0C9
	LOVLNttWC6LFi444H577ing==
X-Received: by 2002:a17:903:b0e:b0:2f7:349f:a746 with SMTP id d9443c01a7336-2f7722fd226mr43494095ad.16.1798001786010;
        Tue, 22 Dec 2026 20:56:26 -0800 (PST)
Received: from li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com ([49.207.201.152])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm83951875ad.73.2026.12.22.20.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:56:25 -0800 (PST)
Date: Wed, 23 Dec 2026 10:26:18 +0530
From: Mukesh Kumar Chaurasiya <mkchauras@gmail.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, ritesh.list@gmail.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, msuchanek@suse.de, atrajeev@linux.ibm.com, 
	renzo@cs.unibo.it, agordeev@linux.ibm.com, bwiedemann@suse.de, 
	mchauras@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, linux-rt-devel@lists.linux.dev, 
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>, Samir M <samir@linux.ibm.com>
Subject: Re: [PATCH V3] powerpc: Support for generic TIF bits
Message-ID: <aytT_CNQAGXQhiUH@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261221125502.609880-1-mkchauras@gmail.com>
 <f3e2aabd-a818-4c72-a72b-9f67705a733d@linux.ibm.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f3e2aabd-a818-4c72-a72b-9f67705a733d@linux.ibm.com>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 07:09:03PM +0530, Shrikanth Hegde wrote:
> Hi Mukesh.
> 
> Thanks for following this up.
> Also please ensure to run ltp and our CI suite to not see any surprises.
> 
> +cc venkat, samir,
[...]
> >   						for stack store? */
> > -#define TIF_MEMDIE		17	/* is terminating due to OOM killer */
> 
> TIF_MEMDIE is an independent cleanup. I would prefer to see it in different patch.
> (Though it is one line code and seems to be a dead code)
> 
Hey Shrikanth,

Thanks for the review.
I'll add this as a separate patch.

> >   #if defined(CONFIG_PPC64)
> > -#define TIF_ELF2ABI		18	/* function descriptors must die! */
> > +#define TIF_ELF2ABI		21	/* function descriptors must die! */
> >   #endif
> > -#define TIF_POLLING_NRFLAG	19	/* true if poll_idle() is polling TIF_NEED_RESCHED */
> > -#define TIF_32BIT		20	/* 32 bit binary */
> > +#define TIF_POLLING_NRFLAG	22	/* true if poll_idle() is polling TIF_NEED_RESCHED */
> 
> TIF_POLLING_NRFLAG defined by include/asm-generic/thread_info_tif.h.
> 
> #ifdef HAVE_TIF_POLLING_NRFLAG
> # define TIF_POLLING_NRFLAG     6       // idle is polling for TIF_NEED_RESCHED
> # define _TIF_POLLING_NRFLAG    BIT(TIF_POLLING_NRFLAG)
> #endif
> 
> So, please remove it.
> 
yeah, i'll remove this.

Regards,
Mukesh
[...]

