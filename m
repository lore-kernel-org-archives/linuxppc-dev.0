Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6999B606A329
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 09:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5LL99zH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqmFC15qqz3bfY;
	Thu, 17 Dec 2026 20:48:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797500911;
	cv=none; b=XEhN26dWJu8b+39GiFiJLkpetjWzOThEkx/6Lywew3v3//4M1k+iAfUJ1rtB8SVlGyo6Xn0+tIoo9GljF5YLwxDk5NuxC/3TqcHKtOKgj+h0oaFcLRs93BNvzNcrANmA29/+/CPxM+5vJ71rGXs0hf3Mh4jQmSO3sWVLP1bTmJGSFv3LyZbZA1Ro08PJGt+bFIvWiWtwFmh4a3GI1EMD5zHPd8mIJtXRgZOJDW21zv9gYEYtg/mxpNVDP1DiiFJss+OvCSl1HrBwPfBbC+x1trWXwr9DKKSp/TXErAzb5qyPs4wY3XGk7IyUQ+43oIHxPcIhe5mrsETbUY53CR3lAw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797500911; c=relaxed/relaxed;
	bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=EH5lYjMbZ9ujtItIhY3aQDywoI9T1Uy//RdcCH4OV+JkHTV9X1TfIsneAwVzBX+0u/5fQtBtBJKb5Z+8EnJgCim0e6gA+/aKN5tu0/+pX9ReiKoxy0tpAbSn+5oPfFha5AKxTFsqD00X9+4OKqAiYT9fRHk/s403jSo8QUXVRGqP9d2TuJkcOrTVoL/ZPcF/E5Wo0U8kI+AyPqYViwQhDA3ImO6hInHe2poeaKZ0oAiG2gflQLwJdfKkJFYT/8Kl2rl4kAgx/6f2sK83JYomtlDYGnEYgjWUpC2HIoFZ1+B5qxxnxMfFUZyfXIOcFnRolKBrh6Iv3+2LNaX5f/t8jQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5LL99zH; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com; envelope-from=azpijr@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5LL99zH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com; envelope-from=azpijr@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com [IPv6:2a00:1450:4864:20::32c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqmFB1F3Vz3bfF
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 20:48:30 +1100 (AEDT)
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so3775185e9.0
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 01:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500907; x=1798105707; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=t5LL99zHcC7NQ1vQL3HvqMaBswnnefE+wSdUa8ibG1t5lcCYykTris41/tXb8L9wTI
         jeyEdwAqc8e7x+1KzHW2VDupfXap1iKhS1hgKHWMvU6tReXFQPj3oXCCQUy9vUlvWi0O
         ocFlArfnyQsRKuvI1D+L5kLrUT8xBkbISMviALEuuwQ0/GzUxlfPDM6JMTNxTZ4OOAy2
         pyW/dv7dWGg1EfdenVKF0B7QEvAeCOqlXWye1xE4sDlNQiT7N1Eiy/HE/WbCngJo1j8a
         oQ479+LfqzLULRnJxlJVfa5aRL4Riqvs1p7NdvuMiXtj0oA4jVH4LyrVm7iEzb5ahpIZ
         1ZFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500907; x=1798105707;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L64gGTQzKyzfGrNWEjiC2aGJ8BtyTaxyGqx2QtEoY60=;
        b=uRUOy6BnTACTgiQtZsm9io7wEfUxNBmUMvAQFbX9qD7JtskNiwJWvm2/mRBJS15lkJ
         YTOjidHB3DtnbGORj2KkDkX/EkviT5fzTiD7BEwlx4VurdU3weJ+c7xF2TD8X/G40LAo
         zk3WU/VvnWAFnxteRRU5axpiACYiFyv/LoY7vER2BIZmZfC2FcEplF4DUcTFJCQL1Jps
         eIo8IVWPbAeqdd5EEl3QcaUBaoPUpLbIMIQfwZ24NYDrY12z9G5Uqyd8DkZ8tNQUttFo
         TdYBKRJMEDQ4XUEiICXaY9PLgqsNzoA2LUVK2F21Lo3bqGTmNIJ1nyAuOWduLucpxMO9
         zJKw==
X-Forwarded-Encrypted: i=1; AL+hErF32oIuobj54qxn0bWeGHs30ziUIuEzgZw2dCQM2Z3G3O6LWrHAsmkvNeJLciHMUeS2dvddXpEAtY9CfkQ=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uFQwNi4cHnjpKO8UWcCydzCUCk155ySisfsy/vfmw69PiJ9JTGR
	ZSvmBCk1ljatWBbrH3JrzOpGTXvawd5NItcYBNVU7IoplHfZTZQK611G
X-Gm-Gg: AZFdTZeU9vORpMYPO92PvXPtXMi+U+zI2UDCR3DU9EH61f4fcqHmfSEZ4JMzAvHbHrA
	hd2CGiwB0ymbb3DOEDu5h/w5EFmDMkvxVFsr6hbXWjYku6a8ltiYutU70MrnMrpF9HnPp2g18uo
	vArFCk5lSMJOP3umBEHtUDvxa8o1gFR82lcgtYWZ5GL9uATPlATHcyAPA/85sRwfg1e2RwWXPjH
	dOGfMxAIwzvb97WXiU1gJhgaRa9FUD0AiPlVWMmkAqFcC/FW4RBM2+5qk1D7Ds+y4SClLREOGXd
	SGXx5fLu2ya+ZAYGwkZXGE8cSkOtKPwehsgNw/ukLsTmUcPC10x6I71Q4HWYlSwgKyEixjIgTBm
	vtwiBjhfk8lTflOpR/NJr35qJy1TEBC8hZNHcln0kSMa4NgjfeMeu9tS0J61a7U+TG/6BMk3Ni5
	0DFGnxddg1/riCBH8MOUFma6JcFDYay/8MPJM8q0//THPP2xCh6LHumMlvyiNZmQP1uo425Sl4P
	4qK8NKh0nGRC3fCpoI6ei5nd7KhV9re+hXGqbxSEC+hqLviY2xLFm8HmP4rTwrYUIZJ99BEGa+T
	X7cmzfMAD8FMm+QN5DGmCQSzQpcHY6vp0Agr7cB4ekq6Tm9OVJW+eW11+kzTyrZTcCc3uRosGDl
	znw==
X-Received: by 2002:a05:600c:a09:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bd9e0db92bmr23836645e9.26.1797500906729;
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm201507605e9.13.2026.12.17.01.48.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:48:26 -0800 (PST)
Message-ID: <4464e3dd-d204-4e68-82d6-7c0840dfdd75@gmail.com>
Date: Thu, 17 Dec 2026 10:48:21 +0100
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 15/28] mm/huge_memory: deposit page table before mapping
 the PMD in UFFDIO_MOVE
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Balbir Singh
 <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>,
 Xu Xin <xu.xin@linux.dev>, Xiaokai Ran <ran.xiaokai@zte.com.cn>,
 Oscar Salvador <osalvador@suse.de>, Dan Williams <djbw@kernel.org>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Mike Rapoport <rppt@kernel.org>,
 Peter Xu <peterx@redhat.com>, Suren Baghdasaryan <surenb@google.com>,
 Chengming Zhou <chengming.zhou@linux.dev>, Hugh Dickins <hughd@google.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Naman Jain <namjain@linux.microsoft.com>,
 Michael Kelley <mhklinux@outlook.com>,
 Roman Kisel <romank@linux.microsoft.com>, Dave Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jens Axboe <axboe@kernel.dk>, David Howells <dhowells@redhat.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>,
 Muchun Song <muchun.song@linux.dev>, Dave Jiang <dave.jiang@intel.com>,
 Steven Price <steven.price@arm.com>, Rakie Kim <rakie.kim@sk.com>,
 Mel Gorman <mgorman@suse.de>, David Rientjes <rientjes@google.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Kemeng Shi <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Lorenzo Stoakes
 <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>,
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-15-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 9:03 PM, David Hildenbrand (Arm) wrote:
> When mapping a THP through a PMD, we must deposit the page table before
> setting the PMD. On ppc64 with the hash MMU, the lockless hash fault
> handler relies on that, as it will use the deposited page table once it
> walks the PMD. Note that ppc64 has proper memory barriers in place to
> make this work correctly.
> 
> However, move_pages_huge_pmd() sets the destination PMD before
> depositing the page table. Consequently, a concurrent hash fault can
> dereference a NULL page table. An unprivileged user can trigger this
> through UFFDIO_MOVE.
> 
> Let's fix it by depositing the page table before setting the destination
> PMD, like move_huge_pmd() does.
> 
> This has medium urgency: it can crash the kernel, but only on ppc64 with
> the hash MMU and 64K pages.
> 
> Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

