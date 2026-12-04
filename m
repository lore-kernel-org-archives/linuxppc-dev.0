Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD36606A32F
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 07:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NO9VvJu9
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgkCV3ch4z2y89;
	Fri, 04 Dec 2026 18:49:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796370550;
	cv=none; b=FeulZCJZOHaNAxZ0vgPYkzHftfmZLxXIc6yWmQKKZNKrh5zIzJJpjiGlIYGIC7Z1UGf2MEEREHRRR2vaarMQpxEGVsQAVSnvfvqCssWh6OXzquKNkddvyUt/ziy2KjewChn6FCdVZ0qN6ZcKjHVyxwDDajGot1IkeosxJ+dtzghIkwvtmz/Mb+wKt71aGQJUjnMwLrV6lBVNEc2dcb99LCtyI8Wan1KbedRzm8LIPiph9zhBc/hRBDyetU61xGnOq0Vem7homnSEJKDqngOH7AKv0Byn/gIDB6nWjhN02ba9bDAp1+Q4CBbER5a4CgCYmbP1eX0nz6+kaqd4oMo6mg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796370550; c=relaxed/relaxed;
	bh=EWQuh2yx8XO6U2tEIHeEeqXSioB0mx65SjbINMX02n0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=OD7SU5Bk0cufSN/yavApUXnc+pWlyjCboUF3CM8uDvYI3ao9gtxI/CbV9CZL7ebQHtX2DOZ0IuC3lvDEDmRsxhPVFVK0E7nO9LE5ox3PimYP2Ij2Vx5SFxNdWVy9NO+LxlPl6TRM2R+c8mDcMzz2d3OhnDSvcLpnxoaMMNFZWCZ9TPctysKYXPERqPP1COp6stXm4jI1E+/w5SvrZgnJ2QbEvxOSKJ/Na2et42DwCCq4xD4hPtNGi/MNnXqxPk+iMIILg7sit/ObaER/V+VKaoaI5AdAkOHZ9zft/XnR9zLfW5kBqE2JGhrgYfmANiu3lYLExoIKchD1CDGNSzx9qw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NO9VvJu9; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::d; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NO9VvJu9;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::d; helo=mta0.migadu.com; envelope-from=lance.yang@linux.dev; receiver=lists.ozlabs.org)
Received: from mta0.migadu.com (out-13.mta0.migadu.com [IPv6:2001:41d0:1004:224b::d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgkCQ3RkBz2y2J
	for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 18:49:03 +1100 (AEDT)
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=ywp95w6ofJO27xw09yA7WJaaPY3jYEsOHWW+1one34A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796370520; v=1; x=1796975320;
 b=NO9VvJu9GCkQXPV47z7Qnuxfc08xOyi7uUNxOl/E6ZxCqFrCHv9RHxQpSCp5zn0eUtUxQpOK
 U9YiMWapx/83VrGbNj2IyO2/hOv3C2KvAqeIMBm9HehbdQpnKSscc0oJ2TtDcvE6Y/4lfqbeRRu
 4zBUWp3gIz1UXkkTyjMAoZkg=
X-Envelope-To: linuxppc-dev@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id e7397fa1234faa40;
	Fri, 04 Dec 2026 07:48:40 +0000
X-Mizu-Trace-ID: e7397fa1234faa40
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 4/7] mm/sparse-vmemmap: support PMD mappings spanning sections
Date: Fri,  4 Dec 2026 15:48:33 +0800
Message-ID: <20261204074833.29701-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-5-songmuchun@bytedance.com>
References: <20261201115651.3400202-5-songmuchun@bytedance.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:48PM +0800, Muchun Song wrote:
>Some architectures can use a PMD-sized vmemmap mapping that covers the
>vmemmap space for more than one sparsemem section.  When such a mapping
>is created for one section, a later HVO-capable section covered by the
>same PMD can find the PMD mapping already populated.
>
>That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
>for this section.  So mark the section as not HVO-enabled.
>
>An existing PMD mapping can be reused only if it came from ordinary
>vmemmap population for a neighboring section in the same PMD-sized
>vmemmap range.  If the naturally aligned HVO-capable compound page spans
>that whole range, the mapping must have been left behind by an earlier
>removal path, so warn and fail instead.
>
>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---

Took me a while to see why an existing PMD leaf is fine in one case and
an error in another.

Ended up drawing both cases:

         |<========== vmemmap range under one PMD ==========>|
Case 1   | ordinary section | smaller HVO folio              |
Case 2   | one naturally aligned HVO folio covers whole PMD  |

Previously, finding an existing PMD leaf while populating a section
eligible for HVO warned and failed in both cases.

In case 1, an ordinary neighbor can install that PMD leaf first. We
now reuse that ordinary mapping and disable HVO via
section_set_compound_order(..., 0).

In case 2, no ordinary neighbor shares that PMD range, since every
section there should use PTE mappings for HVO. An existing PMD leaf is
still unexpected ... so we keep warning and returning -EOPNOTSUPP :)

Think I've got both cases now, LGTM. Feel free to add:

[...]

Reviewed-by: Lance Yang <lance.yang@linux.dev>

