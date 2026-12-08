Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5097E606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 03:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANC9ae1m
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk3gz5DJPz2y7W;
	Tue, 08 Dec 2026 14:03:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796699007;
	cv=none; b=SZUWBKeQJ9fkUHtnVcs5WWgjcjJS1ixTVDPCpa8mN5+kO6WypUE7KgRQ/4/fXm9gIMeb+uKZ3JHXDaO03TLex8KAPhX53387sSV+JSa2PQ70ss+Vpn8a7PBN3g3p7f7en8MmK6IY+M17gO5aak613w0Hhdk3weTIYRAjmaeYavydP43CdBiQWoCqgQssGtkod9GH6efB5Q/7OJPl7DWvgHyFkxLgM6be/sZWU7SlgBXo/MnqTMLVIxcuBuf8qr4NcGxzZWIL47wVvFLRHiFG/UxQhc5BKuQ1ESkIIDnCsM/X6M7ACT67BVUaJ2pBID9E7uh2HUHADHHzmhwCa/cHJw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796699007; c=relaxed/relaxed;
	bh=JJzyzhi0MuTw8JrsxCu143y/+I6w5T7mvROtzg9Y4eY=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=b3c4cMkIlOxaa9o/Ic0ecxkMDwlyCk64a7ouwwZ0O22Xxzpy3Hr1A3knm78sqegQs/6hSHiGplLSw9MrJL8mGkJt8jQLLYf46ThD1WYxkEbIxFk6wuSkz5K1vAbWW5vZzRzJDl7CJwxWKuVH4B+Q54ogTdtSwXOkasOMPxtow3YdDrenNtd6mBrCbO7FM7omMoS1ITf6WNAnu1156GVjBQSB9k2cCKtZeqNBW2vzCOCBSnHuy9R8PJTYcE46LYOKUnIaZMreGUKOZ2zMmRcQyLqVwgDmHUubxUkoh4pIJPrV+e1L1B4EXrvxusjtyYwcVB+CHoDKdgs9g5pRCilVPw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANC9ae1m; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANC9ae1m;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com [IPv6:2607:f8b0:4864:20::1334])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk3gy5N8Cz2xqL
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 14:03:26 +1100 (AEDT)
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-3874cf36e63so6258882eec.0
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 19:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796699004; x=1797303804; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JJzyzhi0MuTw8JrsxCu143y/+I6w5T7mvROtzg9Y4eY=;
        b=ANC9ae1mz2qgGPAUbSZ9h7WAzChPxFnLUakDvio4rxv1Az7s+a5RkddgfbRrNsoPlT
         2zkNpr3IMzUFdkjKEQwI1eKnIDhFDr7n3njYSWzakTD9MweKB1hKveiBtnpaywo+r5ax
         Inzbt2O+/Rs5ARD5yHubwFa2oNqt7IAlXsQjMKRWS/BiTCKsJ68FVTb4lK9q4aRHwatD
         ehrtIcME1t8ImfiJHWcEUD0EP+AWeK2GPyUfOUD7MnArmi12VS6mOAEt2jBIEQzEDgPX
         lNqUuo/P2EgI7if8ZMnF3nDl4O7Vgb8Ha78prXe9cCSQSIjlG91qSgzwV0VusKWqOeLG
         Bukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699004; x=1797303804;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JJzyzhi0MuTw8JrsxCu143y/+I6w5T7mvROtzg9Y4eY=;
        b=oyYsHuNCgcb5DSQU9+qCTzJJ6V7KxlI35qEwTZUMRzc4mqxtDILFiKE4wq5D/eS5NE
         O0CmMEZI6pbdBdGZEhoEggyWRZ+K5haGghOZ0DTocfd8T1SN19HD2alJ8JBJUzmpaLp6
         bOeKzTjcy15jnCk1gk6hK7geMi/L4yFs+WAM9hE7DK2edp+93SHMrJmxUeoASoaCU3nL
         8a/W7nLNBHYQA71cCmv3sdnjxLUOe4tK2Ru0yUv2ELyoWtrGNQOzYDbKxFaBwuyggv5v
         qKU4w63LmfuhJeMos3RSVt0rzGGabGHsAk3htsPc/N8dafTJUQIxbWw82oLD8d8c9lAG
         c+iA==
X-Forwarded-Encrypted: i=1; AL+hErEUqk/AREg7d1pFk/3zqaeUYSwCt1pztAy1+LiomDIHGXI2XnQ1nx7o4I1j1R6LxFoY2rFU8KxTfr6cZBY=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9al5MTI8krNvSajZB4CUWjSVUSt12bNk9tPetf8lcq2ItJtnjX
	rficPq1/zQz4m0WKRKRM9ajifsG5BbAcMlAJVhMclbTqJO+aJA68foj1
X-Gm-Gg: AZFdTZd2a1+xvLWkUcIYJlLdgrzGje0H9SrDsyxrwASpZOBiIXQaGykkpDIA7IdTInW
	/BfNCypVhrYBWAfxxKmLt5reaH2QbHgTVM9FdNMhcaIgHyfECZRN9nq0Q+dxRIyhRv/SxAwZaeH
	9sYsW/inA3cb/G1tX0qOC8TYIaDrGv+hGxn4XfRkktfsaDSmDLhFQKw/4Y0yvNakh3x9JGfymoz
	yQAL4+wvPOd/UIA8rxvy6vX1lgWxKRfdEz1JIXZXUkegeWW6Gqc7lxrcCdXGnOzE2hrBSQcEH9/
	V+addrojy+jnVTJbkpEcC44zmgUKc9j7eyM6/cni3Q9nReiV1mwuHq/vCAhvP8d53erhjG0jWoC
	Cs7e5Iiht2AfGcCbd7tEMd8E8JtJKYJ8+kOJHiQCUg+EI+o08NQutDZDTyJTi9BPyzEk6CIdgQa
	e2Y2vagnZmqZxLJjFK6y6gwyxhkMXt4bhREK/mBoPPWfD9zy6Rt+eHSsUNP1kdrNVZMHWCzTJ0q
	vWng2r6HX8TOVBHgaUe9KS88F7eDFuN6gwMVXlgKYG5BBJHykIl1FMEQm0CKKdQBbBsYt2r2ObM
	AQPeZ3DMBkDtX21JYNg8JHkpBbD23jrfo6CAovziboNMmtPz
X-Received: by 2002:a05:701b:220b:b0:1b5:3490:d715 with SMTP id a92af1059eb24-1b5d711415amr11408108c88.34.1796699003282;
        Mon, 07 Dec 2026 19:03:23 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm36313213c88.3.2026.12.07.19.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:03:22 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Julian Braha <julianbraha@gmail.com>, maddy@linux.ibm.com
Cc: mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, sshegde@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, Julian Braha <julianbraha@gmail.com>
Subject: Re: [PATCH] powerpc/powernv: cleanup dead opal-tracepoints.c
In-Reply-To: <20261203184304.2549750-1-julianbraha@gmail.com>
Date: Tue, 08 Dec 2026 08:23:05 +0530
Message-ID: <mrqgv5ym.ritesh.list@gmail.com>
References: <20261203184304.2549750-1-julianbraha@gmail.com>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

Julian Braha <julianbraha@gmail.com> writes:

> opal-tracepoints.c is currently dead code.
>
> Commit 75d9fc7fd94e ("powerpc/powernv: move OPAL call wrapper tracing
> and interrupt handling to C") removed the Makefile rule to build this
> target, but missed the file itself.
>
> Let's remove this dead code.
>
> Signed-off-by: Julian Braha <julianbraha@gmail.com>
> ---
>  .../platforms/powernv/opal-tracepoints.c      | 87 -------------------
>  1 file changed, 87 deletions(-)
>  delete mode 100644 arch/powerpc/platforms/powernv/opal-tracepoints.c
>

yes, the contents of this file are defined in arch/powerpc/platforms/powernv/opal-call.c
This looks like a leftover. Thanks for catching this!

LGTM, feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


