Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475D8606A31D
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 13:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3sgF9nw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnNv46Hthz30CZ;
	Mon, 14 Dec 2026 00:09:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1329"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797167376;
	cv=none; b=dviWUsrBu5NWsFmU3QI/d9uGpqglzqpXH9vCEz4RRPnJZc21HRCibMWhc1W5/PZFU+wIyZcAUIoUeiad5nLdMxky+90RKftKePQ69PbJziJFcnp2MVtWm8PMZ8zlqM+a0/zYsZkrjiyzWZUqcx6TO0qOHKbqDtuUKx0e11OeNFuZgivd5hiDVD9qdChNnl5BPPnGCdnb7zjKY4jVRAcvFFAnwHT5vN5ZLfP5aJ/tRmbHncibRbW8Cw+eImV2WguI6RPvueXXqyXKhjDhzYpGMP48vF2R7ByhF3Yd6c7DtcdPuE47v+hmuGRMlvR4fzwMLivlooX7BEMOvxeooMbfpg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797167376; c=relaxed/relaxed;
	bh=ekRHoOBJJpCICR9meSwc+qPFgOlLlmtN51VD7hMxc5Y=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=NrokYEkjyDWe0f46IEXxQwdXBQZlSmp+Je983qolwDrelDrmwDXJq2bHwdMViK8PtXW9SPKjbN9rThWvjE4PaOx/qXvw8UMvixbJxttTfh4GGheOO1byq9HoZaOTT03RVi2gGX71ZJ34BU5u56NEg/gcAQpuqpIQUmhoDFwETvVfHqCfTdlAL+5fIh7pjOIPcxQUx06fkULnAREOCmeO50RtFv76ajkVjxpRh7yHaof6A9XddlMncdPzpZ8QRXZbOX4si1sOKBFmtGS07Y3YpfFv8yLonB8aVmm7VRWycewJ7TboeaIeXevvfCVyA7m8r8Tz4A+BbgSqsyVeDOfLLg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3sgF9nw; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3sgF9nw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1329; helo=mail-dy1-x1329.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1329.google.com (mail-dy1-x1329.google.com [IPv6:2607:f8b0:4864:20::1329])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnNv35sjlz2ykn
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 14 Dec 2026 00:09:35 +1100 (AEDT)
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-385c497bf94so5431656eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 05:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797167373; x=1797772173; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ekRHoOBJJpCICR9meSwc+qPFgOlLlmtN51VD7hMxc5Y=;
        b=P3sgF9nw6uPLrjk2o1R5o5J7UbgO8QrzpukMQmCdkhiyR7QhUB+BweYV4uo/5kZZvJ
         1W2uuk785G6D1Vczq2M3mCBJwN88scE8WMUGNkJhcLT4Vq/JzomZli2toJ9yDGBcChos
         jFa9WQLe3VBnKfbfnnRiEybWgndspBH0Fza0LVXBSnGIa5Z+SDbVPCV6qv9of2jt4TXs
         pzGRg50wm/vXYhPGeGvpyfuIETiYGNoL5gra6iRpiNUDYnXff65I2LaTSAhOUk7r2Uvw
         1WpcvoTzsbhU0fnmzbIK+xxl5MFc2+TiYB2SCQmLCjK9Kq/6m+80S4EoWY1irzVIHU9i
         M7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797167373; x=1797772173;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekRHoOBJJpCICR9meSwc+qPFgOlLlmtN51VD7hMxc5Y=;
        b=vJTHX3dHcZb/rsjz+BzdarAJsli3uKwO2G+NtmVMQs484+gMwISjOLwkMvvrZnKFBy
         8NXpOqB3XBYcH5HUffrnKoi0SCuGLgsp745RDufG9x1Cy4MDWwkfsqAHoP4oeTM7qx7k
         QpCTT5fmmnyhCuzFEzhet7gkBAO58eoA1WVxrRL/vVN6d6P32BrYpLZXEndFvOGPSyJH
         gYpX0NDo4JNa9UqTJUmX9jW2bRQO9y0KsPCO0/gVrhoGa8ELXbcj/6ueXY9452o8+eT8
         OIqBJir9usG5YBDnjwhagnSKgnnCHdBMYoB6Aa3KiarsawXwMWowS5YBO2MZ0HQ0oCgV
         BMRg==
X-Forwarded-Encrypted: i=1; AL+hErEkTlHRwY2GpgC+vXFNwTInDjPDG82j7WezMN72EM9HjiJKnwuu9cz4untsAWKPc6w0GpK11ypdbDnGNnM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9HfdJaKvSBYbZAHxYN8VhMpbqxe/mMm/22Y7PPKPN5ypD3708w
	waDIL6DBM1ntJakbAzuGRC/YpwyH3IZ5XEbEHDtWekf6fX36xPE7GzSU
X-Gm-Gg: AZFdTZe9KGcKTv3zv+dwNNC9aRzneBbNxArsozSAbZJtwNY/h4aU9eHDJboa1qV+LbS
	GjgTLJEioX5QRBMTLfKrgeObB4GH0GhPAT8D9vpE+txAMrnJz56qWDd3zA5QfpapOLn7AgOd/kl
	xWDVjnxphociISqXVvm72BGzy+5KWOIq1OmxQoQbC8RMQuSt5SKzNLPQimafa84/Mx7iPIr8Udm
	8mi9HyHMHNjdFstA8t54zfwLBvCFWkXZjxDvZHsWfkKCZOwu9kyJ5KcyFCEhXayhNCEy7uFCIAq
	mWzG9ZAsX3z7gjgArbX1CAbWw336UqYpnc3Gh2oCLqS4dLXinmh1UjlPnw0QI5CvFcaqZKMx+b7
	jC1FATzNxb5nSGCavxqskKRi4MDkolUaHGQrxRQafdo5yU4Ifr5A7XbvigHUbflshjEPzGOlq7q
	SNPC5LOU7rPTkE+vkWitKoXZQ+v/duBAoLTD2qH4AtYHSTh2QgKTz+kGNKlc0YNmGikvDcbTv0y
	0bVu8vkFpsfUfGd0QhzkmASsmpgy6uvm73qp8x6+uD96x9726cYq2lv01XGfh8OXUSxxJqEL27K
	O6PsG46kx7HyxLjkv5vLNRwrRBquam4wAAsGvK1YkJVb7Zeu
X-Received: by 2002:a05:7300:1486:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-389f6340974mr5387984eec.15.1797167373249;
        Sun, 13 Dec 2026 05:09:33 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm17152572eec.24.2026.12.13.05.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:09:32 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <muchun.song@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Chris Down <chris@chrisdown.name>, Alison Schofield <alison.schofield@intel.com>
Subject: Re: [PATCH v2 0/7] mm: Generalize HVO vmemmap population
In-Reply-To: <7F416D95-2BA9-4150-85DF-21FA3DD5C256@linux.dev>
Date: Sun, 13 Dec 2026 18:35:15 +0530
Message-ID: <o6aptjp0.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261209215512.dab363645ef8b957c52b845f@linux-foundation.org> <5wx1v9aj.ritesh.list@gmail.com> <1E705344-0E1D-41C5-8A95-6D7A658C1959@linux.dev> <qzfluc4f.ritesh.list@gmail.com> <pkv5twp6.ritesh.list@gmail.com> <7F416D95-2BA9-4150-85DF-21FA3DD5C256@linux.dev>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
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

Muchun Song <muchun.song@linux.dev> writes:

> This is the exact solution I was expecting. LGTM.
>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
>

Thanks Muchun. I will address your review comments and send the fix once
patch 6 is merged into mainline, so that the commit id referenced in
this patch stays correct.

-ritesh


