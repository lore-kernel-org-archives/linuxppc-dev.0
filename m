Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD724606A32F
	for <linuxppc-dev@archiver.kernel.org>; Thu, 17 Dec 2026 08:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Naab4rtl
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqkPl2mB4z3bbm;
	Thu, 17 Dec 2026 19:25:47 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::729"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797495947;
	cv=none; b=JSCVc1YAKNFPA2MxO6oAvYRfxW7vPjKpskU7AXVlpMVbtv7xbc5JfaPGwyoVR0deKv/TAAa5OhZpq0lpIMXdi37/xK3ljC849xMQh1ByMjtrKYaSSIVQovaGloQ356xGmkepAtqL5QtB5dMW7Jfq9HeVCqoLlcV9hLr/ZT7LMBRBbYGJE1Zo1pieKVXi/kFOZJX0bI7gniIWLF8XYe3hPAELo/Vtrota9fmgq/EkR86IfYI3beVm+CxS+ep1FOjk8g13DxIFG9HjNXhNghxdaTDGkxMCc2P2WxeQIAGrJ629j9bpw/X7EmWbkD1tOe6FGdBcnwy05XMjlWh6uOcsmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797495947; c=relaxed/relaxed;
	bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=b7PJ458A8Wd8xam9rzpmseeXwl+zm5R3hv+Isrrum8RwGCxN21UwmVuOMPh9BNoYqAO9GjAxKlrq1SzlTx49w+TiZ1EIlRSgMgZdBQrmlpNZgr40AAVLFvD+2p21Pex2GxZ4ytE21bvWt+vLtbc9WTKy9kz2jmwBTb/0PuIBH0w91la3BmOev5Hb9jIFpFhNHOrEltHzTVfGUH57zjqENJr30bor4+g+p4ryJjCA7AljT3koyUpagt05vaUgdLUPVeJnezurQT8DTGFLOH5K31mbC516A4fV0AUs2dlfSt+z8T28Rr72fO6MXaBnLUj3Ug9vfn/yvT3kg/CE7Ko6iQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net; dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Naab4rtl; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::729; helo=mail-qk1-x729.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org) smtp.mailfrom=gourry.net
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=Naab4rtl;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gourry.net (client-ip=2607:f8b0:4864:20::729; helo=mail-qk1-x729.google.com; envelope-from=gourry@gourry.net; receiver=lists.ozlabs.org)
Received: from mail-qk1-x729.google.com (mail-qk1-x729.google.com [IPv6:2607:f8b0:4864:20::729])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqkPk3cDcz30FB
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 19:25:46 +1100 (AEDT)
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-93f20b304c0so43247485a.3
        for <linuxppc-dev@lists.ozlabs.org>; Thu, 17 Dec 2026 00:25:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797495944; x=1798100744; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=Naab4rtlzxA0HdKvIHinDkGj8y0Zk81/0/3I7EHfACQprpAMN/oEUpwvUB3wsEVnNP
         F9irXvtaNvjnxEHMuJVuvVIJlZ7aqgH7r4XJ1izpkb2gZx3kTrGPCy2zWIY0yJ2T2/Vy
         OPrLZS+/2SUSqPSEiYIUbSxUJMO2GQEP6Rfs1qcNcdkNhsalNMoa+L5s3H0o+xmROh9k
         /AwrMJj1/zHIvkn7s96QnTtAS59ZqNw/bzo8rhr8D58ckF1pGJVm5vaaHrqx0CU+uo+k
         Z7FhdZgkw0Sqgs52w6sMMQo79bgVTAuNHEt23bpbzsKgc6qHhxVPFVZ8b4cVqaj/gX5x
         1ipg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495944; x=1798100744;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+ekkJ/pWne14dKecC4E6yLb3LSH00wVRa22B3pv/RY=;
        b=T7/EtOhjqZ39S3odE4C50Wkxmi2hMwJ8qCV35DgPkOooaXUP0nXLu8EET6bq1hiKaY
         gxnTzVlpEPEXUXI1CjzK9JQoUWOhC1QjB0cN7mI/0AXGObB6JuGfWhDOLQvwlxeYULpG
         KO4dN/jldXJKVXyQ+N6EiGdZElacMQR3tVWttiRwPsZ7W765lALUrkIqyX7ApCRXWQ/I
         h+QI6obxHU6AH82/GIX3iR2eRkrTloY1lnA3PK1pG6DiKyVZEqh+x7eKG4o4HH+aY+/Q
         nKLiiCTIMx7PK+mMhhIESDBSWtpsOsxQZa6uSxd/0btejQP41dQx2n/9lhFHs5oWyeS1
         j0xQ==
X-Forwarded-Encrypted: i=1; AL+hErEmoOwN95n+z8sz1DG+3nn0axztI0PKMhCDgJLGWhNwPa+U3worm2U33FMJBrgryIqDYcppLDLM/ASnuWY=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGYNOAZosYzIp9jYW268LFDBTTR2O42otz2dZlqE1b8m1axJf3f
	4HXsBs3n8jI8rcE3f0IPYl7XcLebFsIMUjA7eq98vKfMuPcAlLqCPbYkNg49ukz1KiE=
X-Gm-Gg: AZFdTZepdJ237BJyoUvvos/guBeJT72z83yj9bSnGntRjbaY9GDwuY2j/orRckV4Mq0
	Majm6wuuWySgfHkremSaW5Gl8HANZkvGs/RUAL8t2cFOfqjEkOo8u1r7jSoaLSNAM68Nbo6F6Zi
	18dJUtt3B6mnJK99WNpebObKbvUaj8x0XFrnb8Xtg2guwod6+L9ZiUJ0+CUPeGF73B6Ou4hOp3p
	IG5jhoZYHgQoYMe3L6P1vd83S/upaVer2IPxni+Lva6JwYKGHxzYULGbFjvMyDI3aDGXrF8o8zX
	UROuxg+2e0cz7toYsv1sc0Mx9LlRU9+zfFZcNRG3eoIUKqJ2Rf2sIpUve2Vwj7M0RYE2w8h+FpB
	GPIKze7P8U24e/B2UWTEMB8pIukzMxEPMygXsBor9bGdoPCptv6dIMPyNTeiWMDbScprj+nIC/p
	reMfN8GZW76ZIU//EENmmqSWwL1RcG7wjaEQ7g7Gzd08V1IpiHdDebvsRUp8qJB7WjH3wnUBGUw
	evZtwhJvA7C7BWpUney6bchYkokiP8upm80bn7+tE2NwX3pZ+l9eBm70PLYKUpHGuI5gu4Hzna+
	gDBR+yeuc/AVhhqispqIP0x/RlrupMV/T0HZxn7Sc21VeMwLWD/NqbCBZoogEcNnrLbWFq9iMkd
	QyvZdNIdFFOd8YR4WKbnlVBT1kv4=
X-Received: by 2002:a05:620a:2a10:b0:949:bbc8:4965 with SMTP id af79cd13be357-94f12b9f026mr167972185a.60.1797495943765;
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e04070bb8sm250936185a.19.2026.12.17.00.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:25:43 -0800 (PST)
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 11/28] mm/gup: don't treat truncated folios as
 non-secretmem in GUP-fast
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Balbir Singh <balbirs@nvidia.com>, Yang Yang <yang.yang29@zte.com.cn>, 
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
 Kemeng Shi <shikemeng@huaweicloud.com>, linux-mm@kvack.org, 
 linux-cxl@vger.kernel.org, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Wei Yang <richard.weiyang@gmail.com>, 
 linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-11-294d43c772ab@kernel.org>
Date: Thu, 17 Dec 2026 03:25:42 -0500
Message-Id: <179749594212.2329398.15834224923485483660.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 21:03 +0100, David Hildenbrand (Arm) wrote:
> GUP-fast must not grab secretmem folios, as they do not have a direct map.
> Since commit c494788faffe ("mm/gup: fix GUP-fast fallback for
> NULL-mapping order-0 folios"), gup_fast_folio_allowed() treats a small
> folio without a mapping as not being secretmem, assuming that secretmem
> folios always have a mapping.
> 
> However, truncation clears folio->mapping while GUP-fast might already
> hold a folio reference, and secretmem only restores the direct map
> afterwards, in ->free_folio(). Consequently, GUP-fast can return a
> secretmem page that is not in the direct map, and the kernel can oops
> when accessing it. This only triggers if IPIs during TLB flush do not sync
> with GUP-fast.
> 
> Let's fix it by detecting concurrent unmapping+truncation by looking at
> the folio mapcount: if the folio is now unmapped, we must reject GUP-fast
> and fall back to the slow path.
> 
> This has low urgency, as the race window is tiny. Still CC stable, as
> unprivileged users can trigger it and it is easy to backport.
> 
> Fixes: c494788faffe ("mm/gup: fix GUP-fast fallback for NULL-mapping order-0 folios")
> Reported-by: Chris Mason <mason@kernel.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reproduced and validated, otherwise seems reasonable even if it's
kind of a wart.  Makes me wonder if there are similar issues with
secretmem elsewhere making this assumption.

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>

