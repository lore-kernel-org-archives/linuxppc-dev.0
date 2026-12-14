Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A68606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNuTjesg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp9Jk3GWMz30FB;
	Tue, 15 Dec 2026 06:31:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::236" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797276662;
	cv=pass; b=MmIyth5+A9xrvC+1TVd2DDfn1xJ0/1unhkiyQzVu22yQ7PUpQSHJYdB7gO06U6/KRmz2wp5rH6vpvvJRczI2c5/PnS5MQExITlvMG9GPB92etB8uNwgY4DZATYZaOFdNZweGR6amMNg9w0vPcQLw+eKagqfasPVJpFXkUsHLQqA6QtOPfFLLJklCg2Q7PgYeN0ajsleSPPgDE+MctEiNKbgsht2Aa/nxRs9Qs6cr4xJJ/g22F8Fzji/JMKkbFzpm5MXviXB3DtAacz5klIwMCUnLOO2RjoIs09LCtXVtwyVRp9XKMVcWDiNSdhzKXkkzE5mgGuokEMvKEHocynP1Wg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797276662; c=relaxed/relaxed;
	bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=XCf43eb3jQSV4w8YuL0FKmuSMKtMnMj6UaD9Ys4XcJWQjIP7TMpbcqs/rnNYBrwIEO/Zjj6cLWe+CXMh5y4Lz5a1wi0BzE7lMV2hHKQJZc1Ns2D+va8ClV0NO9tMtedGTsUbx8veZzmmM9zxn/pg+SQthGqokJljsBXJIFJRVUdcxoqCP0q5DhpHuNuC29VnISovkD2IFIVFDeRZsNWlIY9dFN2D5iT2ah4Bv8YfO4SOg4H7l5C8FGBA6uBZ0xY3/AunxHzRvNmm+lrBW0O9UlXMVxhhafpP7VjeuYIAGTTaOE+DftQofyZA9R353G/nb2rXo/LhbiopQ+GC+b6IkQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNuTjesg; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::236; helo=mail-lj1-x236.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNuTjesg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::236; helo=mail-lj1-x236.google.com; envelope-from=mattst88@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-lj1-x236.google.com (mail-lj1-x236.google.com [IPv6:2a00:1450:4864:20::236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp9Jj4jK8z30DH
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 15 Dec 2026 06:31:01 +1100 (AEDT)
Received: by mail-lj1-x236.google.com with SMTP id 38308e7fff4ca-3b02426c82cso36814901fa.3
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 11:31:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276657; cv=none;
        d=google.com; s=arc-20260327;
        b=O0/nIVu78/FQ0UWfwD8L/MYEa96J62TY30XPURmS4C314mkKxkG0KDr/DW2ATEmYD8
         81NK9/Uy5OGg9YlZuSUSXrqgeSBiZ9gbx/bRMr1liwettnhBnqEyEmhC9DUEdHhSkvtv
         OUZL2HRu5RoHRG70WF+UwZyFS+DA0tCfBVd/D8IncfAdl3slEu/IiN0GEHalr2W09nGe
         6fAeyb3IMpRyBDdsho7Xeow0CsiJfDegryNHoui2kyIpSVMrjQUVyBb6nNF6mI4DCcme
         K5Nvw5prLmcvylzic/DeFfL6ePLnvQ4AnRit6vv14nrLh7NOYhQQdzFbAhz7MhypqiXt
         u1/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
        fh=TuM+bGf+xmE6/qLywyAmCIwKnYT0MxdcpZ8rXJWNChw=;
        b=M5Kd03Yi3SN/nvVFoyqemSbOxYDcOybEv+3TmSvTUo9BCYzjo0tOtvyhpPTk0Lji0/
         iAKu7M9HHoPDPN1ToqAA+E2JuWjCrzFmp+8luxEkvbzFpNjaUrhCZUt13upxOQfF9hFu
         eunOTsiIdyN8ZRJV469bFSwKSJAWOUVR2h0DZLBR4054I+FUcy1a08iHShO1lE/W8xSw
         yn62ttbmSAn9qHnePHYKBOC6zo7sNKny9bHxd3L+E7equO1YFntr8uxjHRFYKbw5pDPs
         rKBgzgX0S48NLOPaXoxkpZ4BUoYoN+w06esEgZ332LjsWMd5MG7Ki1xVp6FG4j52/2Yy
         HB8Q==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276657; x=1797881457; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
        b=LNuTjesgUrm/UTVPSiVFPKHQQbsorblypZ9o7J8pNEoKxACthjJZvQw19ik9rw1CjG
         78jVnVNjX9pq4s5bIobgQ944yj1+0xDg/sW6TmUq7yzc2E/W1GLSRm87rfRqbTA/FbFl
         IX+V7mxDbD0cLcTrdc79QynLGJ1JkBCn5ncbHU0y1+vygdPLFRk/vvQOQlECWBSP2HNo
         Emi0NfhJSuS447c6cq2u8oeHl1qmisaBCpyzJUnXSYJc3bN3q+QSvAoUDaYFGazB4kTa
         zVhfR79WtwLOHSY6wms5DSmeYePYnaR1g6Z6/2/ztzl3obWlx+0fgi7r4HM6bZee1cmk
         OGEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276657; x=1797881457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ejw/IvIXNFUSFmwXIhM5Up7fUYeV8s0SfbuypHFT4nI=;
        b=dBkndB93be1TXtDcD2GR2JH9EKMt//QnyvxsFHuKf6eRtZBAElprs93AwlV1DD+FDr
         gtBLeUsr0AZLxQBWixjF4YQj1Ws+9RGPvTdQMeo+nsEctvcP/s/Bcap+rnWsRMHjjwWT
         +1NZFxnPI06jFjUD5agbRHb8UmRZl/MJVwPz6+ZQ+qO59xeBUKT5BNNwhJlbsXGXkvTt
         DuUXdUdRSJSR9W7j7cB0KS3TSxRW1LUl+uQ8g00jZubmCPvOr1+kByIzI2KtvYZ2vhf9
         +BzQMqDdP/3NqESF9tOhMacVVOn1xClyUuk78pFbbDbG4ny9JBp11znbBTPKRVzIFjzu
         TTvQ==
X-Forwarded-Encrypted: i=1; AL+hErHSBZak3enwICISWHRmx2K4DpGbsE2+HrDecze3VvquHzkKiX4vMByjRd+bRGFftVIvnpTBbiopDkcbHPY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uED2sVGxEPqyO4LeVli0MDbNRs2QwqhWeKKp4BjSoLHcKbvrrqI
	AB9AmD386qw+fvzKUxyb2i8eG3znwU54kUAddORJHR62kC/lsjuwPm6R3BfLtE3wkUyoJ6/LrHX
	NtVILLT4st+QENbge/AcZ8gtkoSluyDk=
X-Gm-Gg: AZFdTZebK6N40jxK2lLy3WI5Ogk4jS8hEljrtbHRJM/GmYBMKOyHgoQDbgBYmw5r69h
	zCJIx+4Aldm3HsjjIab1xjbHn48XSafvw6i9msgxnHoNPOmTxRJr3PtVYAIpmuyq+dCDC1/QI+7
	NYnS/OvRvw1N70XRPmZR5vMfHqJKBHOO3AYpDCEkbj8NoZ7nMnfs2e+XIV0qLBIly9amyK5SqQz
	m/a3p9spUe3DfeCMgLRiRffwm+lqUXdXTJzTz7enIwoTaQuGDobFAIT9ojT4Kt11aalU+yaS8EC
	P/8tU5QZcl4NaFD3I/oBmTRdsRHoFP2bC+zWhecZyM04BQ9NgDeMtk/Qf8ypQMd5zDwWzroYERV
	fLe+0iuZBWdhs5Ju9Zw8vxvjxDS46ey41IcvSrLgt93glJkmfI2rv/RtgKKUk/66oIhWd02YMFT
	UPAKmzKz8BloR87orPFWnltR8hEz1DmIWC3ZYH60CZ04tbjKA=
X-Received: by 2002:a05:6512:2382:b0:5c3:9936:bad1 with SMTP id
 2adb3069b0e04-5c53e7a6231mr20026e87.42.1797276657031; Mon, 14 Dec 2026
 11:30:57 -0800 (PST)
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
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-3-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-3-sshegde@linux.ibm.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 14:30:44 -0500
X-Gm-Features: Aa3M54qmcf5P_Kk0ProGuvZyNZ5_WXzPvSD8-rovcP00u5d0UCH9lUNshQEN5Fg
Message-ID: <CAEdQ38EOsjpYDx_fKtiCgX28FWtEkLiBYN0+gEFoRYSHDw9-Og@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] cacheinfo: Support unified caches described by
 d-cache properties
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, jhladky@redhat.com, blum@kernel.org, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 5:44=E2=80=AFAM Shrikanth Hegde <sshegde@linux.ibm.=
com> wrote:
> +     if (!of_property_present(np, "cache-size") &&
> +         of_property_present(np, "d-cache-size"))
> +             return CACHE_TYPE_DATA;

The powerpc code this replaces checks in the opposite order:
cache_is_unified_d() uses the d-cache-* properties whenever
d-cache-size is present, and uses cache-* only when it isn't. For a
node with both sets of properties, the old and new code read different
ones. I don't know of a device tree that has both, so this may not
matter, but it is worth a sentence in the commit message.

