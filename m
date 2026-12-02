Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F56606A32D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 22:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QrCUmVWa
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jftR55Yy5z3blc;
	Thu, 03 Dec 2026 09:56:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::b134"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796252177;
	cv=none; b=D2dhdRSAblLfPGr0wjRaE3+1G+lfDnaIEYEuF1Ao5VZwf6MWr/L0zh+KM335yrkVmG96+O7f7kPPGH7IZpgmmy1ZsRVMdKzCDPUCo4d5oVEXY5ST40/e5Vjefiz+b3Y4hLCBXqBvovrJRIo0uNnr2jncVOtQJhJ7PAyHX4XksQfmyA+UJ7NILjiNLJh8x4R5Veg+yGupxuQgd21WsBwdwUnP0tzRSsOqK8bmOM+827nw1Gmr419oHbouAZ2C0bXFNrCPZ2Y789JgAghaLSOP6oo+sYLL04+W44YWJvJr5HgHZSDzXLdzALUv1e6ahsSNdqvY7iFC5JiZNtz9+i74sA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796252177; c=relaxed/relaxed;
	bh=/85p30848/VBe9qaSE3porSQs+1JAVo3dAvGxLNxhxI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition; b=jAj2OqA5I2OFLFzZkGC8UYWPcrTZg88hdzS7/Wo3ilCzRjsy6UpxlUP1M/b6NB8O7WfghisFNUFHI7GgBzCJhykVciG90ieg34d0NKZapIkaWKeNzakLm3doegud6dcvx7O9himetW6H42HwM/pGTVeKUm/gMSPfMM2LGS87892dnBk0V9iEFW4v6xDsTfOLhlZHMaTkQ43noS+INyf9O6jIgDQgWriE0RkDwrBpTLdeBXQdOwHBwA0qG5a+nNbWqxJp2kAnP3ihYGXs76tBA0Afr4bWTZjAH1NdhRnZLbeUanzu8AXS/MLmGINy/wiDTUtTT5FDqj+WsXScjAYIFg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name; dkim=pass (1024-bit key; unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QrCUmVWa; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::b134; helo=mail-yx1-xb134.google.com; envelope-from=chris@chrisdown.name; receiver=lists.ozlabs.org) smtp.mailfrom=chrisdown.name
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QrCUmVWa;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chrisdown.name (client-ip=2607:f8b0:4864:20::b134; helo=mail-yx1-xb134.google.com; envelope-from=chris@chrisdown.name; receiver=lists.ozlabs.org)
Received: from mail-yx1-xb134.google.com (mail-yx1-xb134.google.com [IPv6:2607:f8b0:4864:20::b134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jftR46Lkkz3bkd
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 09:56:16 +1100 (AEDT)
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so16084704d50.2
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 14:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796252174; x=1796856974; darn=lists.ozlabs.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/85p30848/VBe9qaSE3porSQs+1JAVo3dAvGxLNxhxI=;
        b=QrCUmVWaPdpXE086YZgRt4RvRygBMbsdhGTVVjpdhmlLV6YXwx3ohivxU+ipXZuvfH
         ygzNEhff9XnACK+wz/bsiD/p6LoRVudY6srosZakkd/DGArH0V9nAb68OqJg5g9DMYvw
         VoNg78b3zEy5aih9pbGpodZ+Lasld0Dw7yyJw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252174; x=1796856974;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/85p30848/VBe9qaSE3porSQs+1JAVo3dAvGxLNxhxI=;
        b=cYTHXhQs+CHRKCPBKlTOPNHV5GpveJbk1phbi9/khBp/RKRmvnYiBNfG9kz5V1psUS
         RUXzOK59kvx7hn2nHpNnqWDvoONPsldheKmQxMV8FMiCJeYNjMZDEuC4cPaVaIo04dij
         7IgEtXDPvFFJBc5lnEB4XVsCSB3Tu3TzMMpHf5q5xIwTq+7u3SUO6KYUzdsqtUypH1GC
         6GgASMCDyqR3Zoz/CMMnGLA9w+YH+VJm+EJWXsazr6VMKLQ1vZPmTSfhccoMfhimP3tt
         uK/4gOUp6hSP5ee+IPImgIRLS0U9GEvZrBvEpi/1t9fVEPWbRVoIRGR1GUHUyUS3SRij
         iQuA==
X-Forwarded-Encrypted: i=1; AL+hErFYzUiENspV372Ypk5sUrwNwG7OoGtxf6GJ52yI5+FdF7OPuV9oKa4hCLTQtAaj9G6yGiTBy0AI0Gs+Z4E=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+z/qhfr90hLWarqfIacTdJaInbSL2aJsUVk14Zy9p6f53JypkU
	KvsLsOqbZXcgLgmVq0p51rgxrXaE7aRzU1WxRE2yBHzOso+U2ZI6fwFrAoZPPOBi33A=
X-Gm-Gg: AZFdTZftkxosVmBDZNaYyMM4CF6LQqP4geNNCt5lBSZLxX7QtiUnGDb0IxX3z6rtJzl
	lq6Id66kg8PPWiI92K5uKfjabQJG+o5pOLtaYzdRy00rOtT8vBschv0bN7zAGvLc82sDm1WA3PR
	1aH/eDvne2x0T7BDOclEzPnTm1aFdcHxCkGhpJFVrxDE8iLqYp7//Ha9SNlcsWqIzXzb1IPjxSQ
	Emyi6lCeYXw00a+ZxPrfxFzyE9i0ifSgWNmglrmbX/mWGflkezmVX4oSY7orYdQZgPldg5e8Omw
	2i7zqI4qeFZHRoJBZ0aU//yU3gC0bifgrqltNCZk/orYj1MUwYlre3VWOhIWPLyumKWnoMuLY4Y
	9E/p+v+yGh9C5+11C6pTZutmMMHJ+0SQn24JSDRemlafim4SB+49uuJJwjMF+5KU+BN1uZ//0c3
	ypdlXif6D/ImCxSp7DB4cb9lY7m5CgVO9VAX15IYp54YeB1OenTgc3Tbs0puwmQD4OE8arzTObc
	iyg3Ho11d0ZXlEkFY85a3QmXwlGEzXBTNFxlYTQQC7rcQnuJTvSBvGk7lVjFE2KiBiujn+yYZ8P
	rXi2g3s0+8cXr2onr0cOhHihsA99ir8Y3A2Z3W1pDkIQ1u4nuCaK2IM7F009Wo67hGXOuXWKEEu
	3n6Ty44nxLoiVV9w2HeCGozAoTvzia9RN1NnVbqJi7Ef1FBHJ9ZVBe8YJwbljbgPFm9BKqemU9F
	GjwszPWJQIzHqhzrQpAlPw/qEB3Dy+0dfH1nQ4N/4eU3VfRwXXtSXpSMOSj2h6mUOtiLk9rHjT8
	oD7CD5OeJthj5n6DDMhkPg=
X-Received: by 2002:a05:690c:c9b:b0:8b5:1085:bb81 with SMTP id 00721157ae682-8b5204981bemr172651927b3.51.1796252174258;
        Wed, 02 Dec 2026 14:56:14 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b085bsm167093037b3.16.2026.12.02.14.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:56:12 -0800 (PST)
Date: Wed, 02 Dec 2026 14:56:10 -0800
From: Chris Down <chris@chrisdown.name>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>,
	Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
	Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 3/7] mm/sparse-vmemmap: introduce
	vmemmap_optimizable_pte_populate
In-Reply-To: <20261201115651.3400202-4-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
	<20261201115651.3400202-4-songmuchun@bytedance.com>
Message-ID: <axCiCut6xqnljRq7@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Muchun,

Muchun Song writes:
>+	if (!pte_none(entry))
>+		return pte_page(entry) == page ? 0 : -EOPNOTSUPP;

Not a big deal, but the old code warned when it found a populated PTE in
the shared tail range, and now a PTE pointing at some other page fails
silently. vmemmap_populate_basepages() turns every error into -ENOMEM, so
all one sees is a failed hot-add with no real direction on why that
happened.

Maybe keep a WARN_ON_ONCE() for a PTE that points at another page?

Thanks,

Chris

