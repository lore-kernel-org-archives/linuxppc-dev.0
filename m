Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33EE6606A329
	for <linuxppc-dev@archiver.kernel.org>; Sun, 13 Dec 2026 02:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTKSZo9h
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jn6X760kRz2yMn;
	Sun, 13 Dec 2026 13:22:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1332"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797128535;
	cv=none; b=aPPxlfs1L0Txp3vZovdm5Oelq7q+KVGZ86P4TXTakZREP5t76FFN++GoM29Wh4jR2K4lNC4Czaou30yT3p4nSGsFZ3fgLNPXn/89kxTMURnR1Aok/isC4xX/pSo5U/7l3H5a57XPYsXM3vnEr2ZLDF2CQQGcZbWRs2XE9RP6hiDFFAcaRgly1HRtgFyjBjyB3pXZERPaNJdkBRYQ0jdphDKWK0FmqRsXm5i/BrP4YDquSBDUAXoIAkjdi9KNnz51ZupX1txClG9xGYC/H+LPP5W9zaNKxqnKGUKUL6RG2tQ3FTdHoVc3bpMQ7FKxC0/KlfJ0+0zcTgaAOHN+Cq6ZxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797128535; c=relaxed/relaxed;
	bh=Ro3g6m4EtqMpzY6cwcWP+xZFoCgWs/RzUM6zGFcw5jI=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=ZIeuGr41AfCQBjgIupBQG+SFHnQFM7D0hdQsow8B3AeA8ZDvCdozhHsbJWibXonkhAUaqQUxNaPQk9a83IDm+ueQ9o6HGGfcftrIEHkhxMzjHGKFqA9Svtabq6WUfYZ5fWpvBXCf74K7bteqRcf2YTuHWaUlMn4TdV/UY90UfTqDx89lqjORUB0Ia4gk+xgiMQy+mI3yBXqKtp9wkUdU5wbBiiEFQuL8V9geoCE36tmTLtNFry5ToPzb+nL8FYdNBYTm4JAoFwlc3R+S0CzaRYISRJNfLmAkNWhRYoo0v4IQsmEGuuZc8lQvK8tah8VxowIHdU/Z71V5J0/c5sX1wA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTKSZo9h; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XTKSZo9h;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1332.google.com (mail-dy1-x1332.google.com [IPv6:2607:f8b0:4864:20::1332])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn6X65WMlz2xqt
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 13 Dec 2026 13:22:14 +1100 (AEDT)
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-3869f03af6aso2328543eec.1
        for <linuxppc-dev@lists.ozlabs.org>; Sat, 12 Dec 2026 18:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128532; x=1797733332; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Ro3g6m4EtqMpzY6cwcWP+xZFoCgWs/RzUM6zGFcw5jI=;
        b=XTKSZo9h6NnC58WD01QadONE58Q9IWqTxsiDWq1+Ci8w0mfEMy8kFZaXvTfhGGJo/U
         G/UJ5My2mUVntQvQ8dPwdqJur4+rZiHfOnV8iHTcos+BgXvF2I4SuYnQas27LL09lvl6
         TzTcvmGwCTSbB+VwF0ZeRyiDalQo/vA6z+lO6V0WSjE+Hbp/Ts1o1fLAHL+qiBA/3leM
         zSI3SM4+/Lh0rDpTY9nDpCn3iQxqdBFwXxSjlehWtGf5oCBF2NudZTmDtCltb+8pvPK7
         JXjuyqSNKp/PuAUVgoH5Ppuuuy9kZrjp5yf8swEEjco3wmvLenoObJ3M/ycWE5iH7cmY
         Gp/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128532; x=1797733332;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ro3g6m4EtqMpzY6cwcWP+xZFoCgWs/RzUM6zGFcw5jI=;
        b=W/1vIOP15ilUVGtUfejxcAZOdHeuKPjouuyOYio+Jacvgg8iRzVWeJGsBs0SC4Y/Wm
         XHIpq655IEFT3UgquJN+HlqHKzB6kpkofB8RjJHEwDKhkUJk2/E2LF1PFkmpPW3ax6Hi
         DrXnbVO4orpB8TPoLPoRtzgzMcEUgl+jKYVZKDQsiEiVayzZKN9xRNn1qLrXudot/cmk
         0IiAEUsmztKwhBlNAnmdDwkhx0CSAhNwfwzKfl2wBrYtttelHJoZaLNxgvS+JZ/HhOIk
         iQSCKZ1dQRDpqUB0qR7zt3jYeVJVQMKtQQT5+nQz/PX4xTf8zZvV+EE4+472kM27G1Jv
         ePtQ==
X-Forwarded-Encrypted: i=1; AL+hErFZUpT53RSB4yJztu46onN4cYxxpMDkpFC7d8kq8OGFNe5kvHu8aAJr56UmZbdVH2FU0aqYy3RDAm+9mbA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHDZbqMB5OOTpTsLH/li4OfMytEPDuWd9rs/hVjNgk9QuAWlDc5
	6LQPY1UO3sqI57olBY6nTOMRnhGcIhgERtwUUAmlx7k20WRooFprpxWA
X-Gm-Gg: AZFdTZeMmW7AMtq4DD7BZSFxzkVGefPAbPR1mq+6Xl/yvV8E7eq/SZSF+cuRv9hxK7b
	/sd8IcgBER9ADr2UDh4DDLXeQGSbLK/8UyJFNBCkOjEWgbMALX39smRCLkbldf9xrsOC0ivtEbJ
	k0dsT05+cDwhAlXvej3T0n6/PoD6fPASQM4zOY9pKSJoGk9W9nxiw79w4IyYXuYy3OknAEINNkD
	T9/zabCUGQ0HGlWEvNwTNpZKNRtIwrtzrTqrznRlQ5vOhagtYO+LkVMxheFLPxyv1y3vws5FANs
	NhzYTFRYweoGnJDe5DzO1U+W67u5qAdvOfjx+9BRczlTZUnUDB1C/IPqDBwkWX9MoZHWnfZ/oOF
	I6gsw7iEIsKdlM980JQ/HFfxK9Ve2LCfeWGiKV1I3J5nXrYDrn/hnagSXfiTMQRZa9YrVD/jIEf
	PuARxLNQZFKDZVIMQ2zAr2Vtt7qi10kSF2IWZkuHbsbnRcCrXmSgfXNsE0w4bob8CuKh9A3AJm4
	RncQ8n4FOy4pndWWk19uVUIhcgHXDOn6GavrNQrLNQMUok5UDhnfF21NLe+gE0EcX+fgfXwMqgM
	h98iDe1vFlYr3x74GmVvJgxHZCA=
X-Received: by 2002:a05:693c:63d0:b0:386:bd8:7abb with SMTP id 5a478bee46e88-389f48c2426mr2450960eec.11.1797128531743;
        Sat, 12 Dec 2026 18:22:11 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm12354022eec.11.2026.12.12.18.22.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:22:10 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 4/7] mm/sparse-vmemmap: support PMD mappings spanning sections
In-Reply-To: <20261205032627.4745-5-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:36:56 +0530
Message-ID: <zeuaszlr.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-5-songmuchun@bytedance.com>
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

Muchun Song <songmuchun@bytedance.com> writes:

> Some architectures can use a PMD-sized vmemmap mapping that covers the
> vmemmap space for more than one sparsemem section.  When such a mapping
> is created for one section, a later HVO-capable section covered by the
> same PMD can find the PMD mapping already populated.
>
> That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
> for this section.  So mark the section as not HVO-enabled.
>

That is correct. As mentioned previously on powerpc, a 2MB PMD leaf with
64K base pagesize describes 2GB of memory and 128 sections.

So that means if 0-1G is ordinary RAM, it's vmemmap is backed by 1 PMD
leaf and that leaf also holds struct pages for 1G-2G, whether or not
anything is there yet.

So, when the pmem is added 1G-2G which is HVO capable, it would need
individual PTEs (instead of a PMD leaf), in order to share the tail
range. Since that is not possible in this case -hence we need a way to
mark the section as NOT-HVO-ENABLED.

This is the same issue which we fixed earlier on powerpc as described
here[1]. We need this method in generic path as well, to switch powerpc
to use the generic path.

[1]: https://lore.kernel.org/all/97f85592bb78a273be8519e6897e7f9b9bd31469.1793070429.git.ritesh.list@gmail.com/


> An existing PMD mapping can be reused only if it came from ordinary
> vmemmap population for a neighboring section in the same PMD-sized
> vmemmap range.  If the naturally aligned HVO-capable compound page spans
> that whole range, the mapping must have been left behind by an earlier
> removal path, so warn and fail instead.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

LGTM. Feel free to add:
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>


