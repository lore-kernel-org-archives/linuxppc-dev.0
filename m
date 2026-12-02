Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113CC606A322
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 03:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=G+mz8Ezf
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfNzy5fltz2y7W;
	Wed, 02 Dec 2026 14:49:34 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::529" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796183374;
	cv=pass; b=VvEViG4D1oQHA4AUiTzsHVvbnylCV/n2A2eC2LwHnH7bEV2+RPpcnbWS43L9m5hcMLWc+6ovggYQw1QFVlHNy+27UftSp7TTIpBedFy45qDoRIuAKI8of/7PvsDwl3jkm9AN4O1/4p8PM5WG/krJWGNraYnFKVuJxDZJ4b/ToTii4RRCIGVocRt6VP6m0OqBx4F0la7vdwFJv1TS3AS2lhY8d//PyThmmeW+FY4LzG4/l9py4CisiwV7t9oHS+VO78aD6BRqP85R5QSRhwIaf2zR7xHLtxv4YBe6vof58imgKzM93FfBE+JQYMWRIcWqVBMwaZTRtoOqiBjJ04YwSQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796183374; c=relaxed/relaxed;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=ftU8VugyiwWMhN+R/QO0sSEctLeBIRXbS1mXwXk1gg9hdv6ZiXab+dB7TGbKj6/AhsqbkEl9VQx/onOLpY62tO8+exvWl5X8dFVKW55L36rAezNJzTX+/TOZNpp6M26bLrVNSptx5xpzz4nGodGLq/W4BDCzUbZVKEUotaAjxjNL12QSIArhUhSMWvmvTd9AKDRTP5Wo5Lw+p6rtGKwT99K+BfXSErzHG0p2A43BRYUW6R6lXyzjF/bbYGdQxpO9tnM1cy4D2E7BJE1kojZ9pivjkfz9ZN7tufTh7tmOMAkE9C6BKpwXkveXoBgIQ2oiM5ZFL8D62rl2YDe1FdRFXA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com; dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=G+mz8Ezf; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::529; helo=mail-pg1-x529.google.com; envelope-from=paul@paul-moore.com; receiver=lists.ozlabs.org) smtp.mailfrom=paul-moore.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=G+mz8Ezf;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=paul-moore.com (client-ip=2607:f8b0:4864:20::529; helo=mail-pg1-x529.google.com; envelope-from=paul@paul-moore.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x529.google.com (mail-pg1-x529.google.com [IPv6:2607:f8b0:4864:20::529])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfNzw6HMMz2xMt
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 14:49:32 +1100 (AEDT)
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ccca948203aso8669563a12.3
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 19:49:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=aop8QOHs2CAv3BHAE5Rnz+ga8nXaab0ENFb4fzdFlqGwzFy6FmFdLxLxk/STZoo5fG
         Hup2Id4SmlXbGZXpu8InTe1zNkm4PFN4noHaTYkAw8iAYux+AXhY0Ty3EH1i4wutGPb3
         Bz/CsGLU3DHHk0j6FzYrOdJq7MJYomRcL+u0sdWM5UvgdSULM8bz69LhwTeBHLcRYHPx
         Sr7d5gw84jPcCcQ0+vfGy/7I6G+WksPjtbdXC3Jvjjk1EYjhUnCtGnxpyfy0WstWkA32
         yOADQQbdvaLsIPEhVOhRMlYgQQ6LJa9wmuH/QDLx8s3NQ9f4Tn3Ok4hZKFCa7FNvPCmi
         rA8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=7D7koATzjLc6zJAftbhj6TJz2n46wx5rzKjxvEoLe6g=;
        b=W0pFk0NrECpazhCKIH+Qt4I9A5GgaD5MvRWo5KXFLsG1cqxfGoYTOml3XZ0WnS/94S
         zAu3Za0hT2E+rEEEa8H/xsuiCa0h7s2HFJmzCRghtn4aExOCzUzMMiqehIVZ8dDbztIl
         PDsHvusotcVjAK2spkufm/RF4XZvrGgc+zo8ueIxNvbZYID0Zxe8DV7ym4/f6V1cOyIH
         8o8IcGH9OZCrDg5JlxrCs41dhK0j9AoQvMzl5fQ6fPdu4xtFQMSpjLvxByZwu/qWZuJ9
         Qc7sJmLVKY2d79X1zCxwhFHJIARsPeuwQ/jdXwPC6kxwdJAIlQbnEd2joPQCCcxIGtSf
         8n6w==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=G+mz8EzfyBkqtBzTuY+spwTMJ7XtNpYa1odZrUHLukVPmI5CNK/dr4FRb4jG7uH/hU
         RZrfjzlrg3TXNNf7G2nf6KvNW1cctzF4bCYPELfZWp9J6XrKFwMzP6pocizY4C9i+6uH
         5MS56RfvgkZZ3qHTgLJLPB9dPBA5PuyoaWUCsZCMSq5aattaC/3lZaq6pq7qJW98Ngw5
         +Mm/PkgtCvzkZ1G3dAZNv4hFIspmUeJgE8lz/NWGZ+uaS7QixDZwtNe2p/38zQnbqNSv
         mNX+Kr8SrYfua3H2naPvUrWgLFqOoKcLVbO3iWnPJdCF0SUYBh6AilR5wXykCSIYfYIv
         HAvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=TbkyqngbmfzORkxDLKfXRiw8/o/8XUu7XK7tXvRneyM8SpijUbwZBstMwpi8pxQNtq
         7lkrIsgWGSJWT9nniS5VTlPkQYndtrvGrfzMAOlBEZGyF+Jrw6whYvBu8hWRG/Zxgur3
         ERk44kLsmi9c35uzKAanChkU6nhbQ4rQnd7uQUy7OJTXs61Bm5W1zY5MUrV/Pq+CzLha
         /LMPNxUbzRxezE3q7jDkzsx0YcsH9TLxdG5JY85U/TdTtAIdKDp27NUWutf6LG02kT80
         WSBH86OgkSGZMUOsCnVC+K7OEwu97w3MmORymSwOthEwabsgqFFW5n4oiVkwPH+SchT4
         vh/g==
X-Forwarded-Encrypted: i=1; AL+hErGAVnRVrNh2OFu0jaWI4E42X/NI1BBTBNHf2uT58htqUdZzdij42OjixQso1N/Zz1UoxSrL18SaYQCSZeM=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9LoB2Ez0O1We+na3+x09gkZLm52eVI7jFVOk/phJXSS6fYgvFj
	jyGHAZDecihyCyuzMMEaI9vQ5KkbyvX/fP9eanqdKXmBa/11wUzdiOv21BCcJ87LTGsHFbo+2IQ
	a3z4c4Gnl86DT55Ee2yjkJm17PB07sj3JiD+cQKjq
X-Gm-Gg: AZFdTZc3PwBz9eaFVhAAbPcaUktTSD3eZ/7Zp1fdZkE/wYvLSKOBIe+zTzpjqo0M/1/
	Qm20FNLwwQUIkwu9aDsxWbJz7paMMFztLV3XZjssrydFKlNP+h9Ft+uXzntAhDgStZS7b0SF2Ju
	Pc13FcL6K8NQHPJDlXtT6HeqqGWP0oWxvEfm4kaqgj9lnPQtL6c8kpRpgx17DbS18jfmIBtc4hC
	jVM31jO8Twt1ZgU1E3thnIJGunAQQNE++20dbBpicWEJBvM0BYi43Ll7bXbnF2bCGi4K3bmhlGA
	5CNTQo5Zs3HaZTWADJfNbMi4rrLB57s7PuxsZaqjRgmEB5ijVtmYf/Ql7HBeKzjgv2z+0PA8vwa
	iyeuciJO8oWVSFA0OyvS+YOP5Q3ZRuaztXsGD1Og6hrBOFkwa9lEH93/A+2vWBqyNNAG/
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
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
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com

