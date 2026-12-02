Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D64606A32C
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 22:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IStR6W5O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jftR55gQbz3btZ;
	Thu, 03 Dec 2026 09:56:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::b12c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796252177;
	cv=none; b=ChcX2lVg6dTJsx9bjMdJGvAteZMlrtyNR/jMh1LdPlph8vgTCYx0TyhZB/5HdD6vzRVFMH8KiT5kRjrMZO7B9W4A36+rSnF2ubTSP00tu0Cx+2TIJdaK0N9Lmucna/z7ITKz3E6ZCecgSSiKzBHE+6V0qX9uE5gbakc0XShwI0APJv0CGgRALWI9vnJVOhBblGenf9S9r0RZ/4ufS4tmti53AdXLG00g2mpmRhA+n8D/9SndBWLC8ijZRXnK7ujLuwJNt9iGVTc7n1n41vCOFmBO0yjR/GiPnNA0cXql97vYkmQBaXqXIm7v2BVcg8Pt+zcfTGYWYm0ZOdKrmaiz1A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796252177; c=relaxed/relaxed;
	bh=tsl004kwsiJ8EO0LziJU59SXRMo7TcGy0LX0jhIyEKI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition; b=FR+rpH87fkxwIMla51XONsY5oTUdckbDKC4gKANkdW+QNrSO7Zhc7FWeQ7toKGmXja17vPbC0wsYAq2ICWqaPfHzLDTZqvcIRYTKn4p6yTc6O8RhskL/I84+74yqWd65LxKI+rJzD9bZRTWI6Mbuxphq3VIjxzUnT2EwEv3wN84nAvWQVHxjkHT6mmqewMpZ4PQR63Rd2iTlF5jS2ABFDEJyoNDpW2BwHangloBhfPiR9m5YXO2V+XAGQV1PN0zai3TGQA4PcJ/fy3IYGFol2BwW3zFm3NaI6MmASlVyCbXeoUhnx48ON8IV2UfEVKoWIWI9tp8p/P0DFJ8kZ2namA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name; dkim=pass (1024-bit key; unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IStR6W5O; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::b12c; helo=mail-yx1-xb12c.google.com; envelope-from=chris@chrisdown.name; receiver=lists.ozlabs.org) smtp.mailfrom=chrisdown.name
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=IStR6W5O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chrisdown.name (client-ip=2607:f8b0:4864:20::b12c; helo=mail-yx1-xb12c.google.com; envelope-from=chris@chrisdown.name; receiver=lists.ozlabs.org)
Received: from mail-yx1-xb12c.google.com (mail-yx1-xb12c.google.com [IPv6:2607:f8b0:4864:20::b12c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jftR34gBpz3bdq
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 03 Dec 2026 09:56:14 +1100 (AEDT)
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-67db6d4054eso15076831d50.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 14:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796252172; x=1796856972; darn=lists.ozlabs.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tsl004kwsiJ8EO0LziJU59SXRMo7TcGy0LX0jhIyEKI=;
        b=IStR6W5OzqmQ3znxjv5LTWK3kGVvYJ7AhRSBod5J67UlDYVD7OO7d7sfzPlNHfmFIc
         Lr0LLTa8VyRc0yEQsovgxy9bt7IwwPXTZM3qYuHxVOJAVBwyJm8qPZSpKQyBwF/CLX8B
         V5im0IzkihxBfGeUpbQv7synNNYDuic4NlwFc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252172; x=1796856972;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsl004kwsiJ8EO0LziJU59SXRMo7TcGy0LX0jhIyEKI=;
        b=pw495feISseQgozwchPajY31y7IBqDe8uRr8n62OkLIgVzxJ81rrP7LSXrAKWuC94i
         8lq5aAH/NU7IRp7NrtvWVtLAUORXLBLoUMjn+Rvjw0XBi7O8Xck62g+YvwTkqE9g6qki
         u+zQniw/bLVR+9+VsPBTUj0SDqa1Upczwi+hofVsq7rXmW6UVMYMkoEI8fwqsNuM9OOh
         0ImB6uJMWPn4h75yAH+aiLi4V6NJrLxG0a9TW6lccAcLgv9zAuPaNV9AdHVYin9LxOJr
         KeblnoPWmfCW6eX1rkb762SQd4tp6Fw0X1ixiAVbmU2hYwMj9nXC8eklOSzNlkr6b6MP
         8hgw==
X-Forwarded-Encrypted: i=1; AL+hErFPp+A4wNSXS3kkZ6Jd0Ido29RftfFeNycX7BLnJRs818CR5lM2FdUnA53jdPPISJ5l4tslowh2E4qn8cE=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8mJaj6jxZuGZ78BZv8yOWfe4IHo9edp06E+tBM4S/IKAZzA3fs
	4swpENfdilaicJCMmCRretfn8vdi8lWepWxfQfXlmbJU5C1EsbE5oppowe0/Dfn53hA=
X-Gm-Gg: AZFdTZeDVPq5uTTnVYb66cuaibFfqTso9pfJGyNqlH+MjJ1TU7RnoKVVj2IJ2by/G/A
	Z9Z6TrEszYiLeRnThicyO6M3V9Ktxq3QcS8EbsijXqsInjjIK6MvxUSuXotxjX6gLZGtWN1qmot
	BTugySKFqESGzWOZO8nBegds1yVwx4gtxnrKGlLE9GG0wIDNMqXOUqbBWWgns0RBYV/dEBvqmIO
	FtZHZhPmuSjaI3BXho7eaAjP/Sv3aC5OpoucWeDuyXBUVAvC3ruQKIZJLGb1c8UTI6aujF0CkLN
	bz6m9tRmt9VQMi8+AQ/tqzCIrdcwt2yh/PPG81asufaEEccXkJGhj0rsTDxfLvd51/ErsvbDJV+
	dxPkcrwcJuZUlrwUvkVVXMs/8/s0/jD6hk+mhSdptCET/7O2QOblyS7hSQ/tZ6wAofpfnryd/eS
	/UwmtdcEGaotPPXUnmYiSYQl0361bVinli33PqMrkIj2RXECW4ZfdECvXEb6b7vqMjsLOLPa0pw
	2iQA6Y5yosLgiZdeFe/IATRtZdC1WSQJtZ4SjFThdG+xqBE8t0dl5aJU9vMbjhkc+iNGcFGPHIn
	pE48MvvTZW4DVtgFTtCgmLse62X0azNN6tipyxmWHth/n15EUgOx0bamKxNWYHs/FzFltJZ/+B2
	CUXFFWq6fR4bRApdMydFjiQk/lYb+IdVUZsTvjYK3DiZBmHuZhNxmaLlopADtyYfu2TBYesx3Ps
	aFw0tvPiX430gsagsujdp0vayAG4/8NqRikoULkoGRa1Yh1GQr63d2GOBnXJfrHVhe0au3hxvok
	AIgQA8hEWnio5IS3mLrM8c=
X-Received: by 2002:a05:690c:9b01:b0:8b4:e2dc:3f18 with SMTP id 00721157ae682-8b5203294d4mr203174277b3.3.1796252171603;
        Wed, 02 Dec 2026 14:56:11 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3378f59sm18027015d50.14.2026.12.02.14.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:56:09 -0800 (PST)
Date: Wed, 02 Dec 2026 14:56:06 -0800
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
Subject: Re: [PATCH 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <20261201115651.3400202-1-songmuchun@bytedance.com>
References: <20261201115651.3400202-1-songmuchun@bytedance.com>
Message-ID: <axCiBtE_UXTe4_Mb@chrisdown.name>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Muchun,

Thanks, this looks good, and it's nice to see the powerpc copy of the HVO
walk go away.

I ran the series on x86 with device DAX at 2M and 1G alignment and with a
boot-time 1G hugetlb page using HVO. The runtime vmemmap PTE tables are
now constructed page tables, they are all freed again when the namespace
is reconfigured, and KASAN and DEBUG_VM didn't show anything amiss.

For the series:

Reviewed-by: Chris Down <chris@chrisdown.name>

For patches 1-3:

Tested-by: Chris Down <chris@chrisdown.name>

Chris

