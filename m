Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5F5606A31A
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 11:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0dIIPXk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfbVx1xd9z2xPb;
	Wed, 02 Dec 2026 22:43:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796211817;
	cv=none; b=l/lQFmlYvLse9GXjWpqvUi3miJ3Y5UedqVqINTy70v/XZEfbKMmyVa64dkTrmMerMF8Vrs+FtsDJbgXrNlWfnG/jjVUjF/m6gdBxQgC3tfm4s82pz1u3XSyb9UKvn3MUyDIApxHsxUthcGnybNbpARVcPlSDgNzsPrVu4cxo+Vd5vHP8WYhL9qPkQSW4YY9FueUqBKLQzlxK1pH2JBvrWqYl/m+PsktuTz8nFQT7M8DR1a1DCFQ+1F9D37k7o/NBPsB9mpP73cigL/aMnH7LnB+kMlThlvkiIQC52ymUQb6FBA6n7jcG4B557GeMvB5TermWOADJXjvCQQKH2Vy/ww==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796211817; c=relaxed/relaxed;
	bh=Nagims29h4nAcRCNzr0LCPSdTWPDggFCPraL+La+GiA=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=DII9VAgniTnHlQMFi/euqnAWvZJOYJCO1ixRnWu4dAyCa83v3ObXj90xGPpCNELBh89Vf1bjYFZPTCfqcEDqHmnUN39dIJezZiz+H/MVZhuqqhN9bPumS6igBV4IrJv1g6xNKNLmYGox3RtUa+CQQ8+LL8dJ2IupENJhA6+pXz26Edg0kFuPVW/leOOuWfSHTNI9wnS9sxBrso97V3rxxgIBC3QWlq+Xs3xqwPRxMIBv61M8NmZDqrofv2JESRNHryj1KU7kXW5gdh8mtjdkTm6Sr1aZdqIgAGAEoiVE/Gw4D12R7M1r3qKvCuoNcoxUfGSyLnOyg5LcGwxcRY+vOA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0dIIPXk; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=baohua@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0dIIPXk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=baohua@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfbVw1tWWz2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 22:43:36 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83E9045724
	for <linuxppc-dev@lists.ozlabs.org>; Wed,  2 Dec 2026 11:43:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61C021F00897
	for <linuxppc-dev@lists.ozlabs.org>; Wed,  2 Dec 2026 11:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211814;
	bh=Nagims29h4nAcRCNzr0LCPSdTWPDggFCPraL+La+GiA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g0dIIPXkwLhJfK20nhuE7BaRW3zeFm0aP3+mOH6zSjv7DgWCf6vAihGRMezrINolf
	 M3QxEr5kPk3CFhPtrDZCKrq81YIsqfEZ2LWp8F8kJ50QufzjCYxJFfi/djMJ9Huzc+
	 H4bGQ8yG+b3T68+gKbZTz0/MzfRhvB9t8NMxKDvyJRNUMzL0CkwJ9ejhEh6KHpY2/m
	 R+dMuaM/Lusc6wPMB5BffaqujvmKFW9TObWM+y/yoOKkDMFBflRIL2pLP9nES4MuEW
	 ghGAppLmY+jB73WkLE2lGMuI5jXINIF1LCNG2c1L/2fvyJJBMs8CD8LZltJjbOSM0x
	 wBTZgNNQCeDRw==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94958650b09so1221148285a.1
        for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 03:43:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGY8omK1660C52xykjLreQHQKanaURVEbNakrpCqtZOtiXjHmu3ImKXwq86pcK0I1S5AKAHBI7VaVeJ07k=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+OZtDGFmk30fsIfylyoSh+eqDFOwClPed82xKEvRvSYPspNxnR
	+lG3HzZBy8tkqXICmBbvUeAggMOvpm2RarcVG1kTd3uFoQL6IMDtnD6u6SASwb5qdXgNFy0QxFF
	/UgtuZjNirKYaBbE7Z80OCGHSqOZ516I=
X-Received: by 2002:a05:620a:4008:b0:949:72f0:cc12 with SMTP id
 af79cd13be357-949baa151a2mr7850242585a.64.1796211813113; Wed, 02 Dec 2026
 03:43:33 -0800 (PST)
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
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 19:43:08 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wK_1_pGm4zvYdjdeEBODWXhh_5qBZaPhrhQ_rfKZCOLg@mail.gmail.com>
X-Gm-Features: Aa3M54o6vCWVVrYfsG9uTpE5r5haNavKKUJmr64OeEiIUJR_fWbVbSAIu3nYYRg
Message-ID: <CAGsJ_4wK_1_pGm4zvYdjdeEBODWXhh_5qBZaPhrhQ_rfKZCOLg@mail.gmail.com>
Subject: Re: [PATCH v2 05/11] fs/coredump: convert vma_dump_size() to use vma_flags_t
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
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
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
	Georgia Garcia <georgia.garcia@canonical.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 1:10=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values when
> determining how much of a VMA to dump.
>
> The flags copied into struct core_vma_metadata remain legacy flags as the=
y
> are consumed by the binfmt handlers.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  fs/coredump.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)

Reviewed-by: Barry Song <baohua@kernel.org>

