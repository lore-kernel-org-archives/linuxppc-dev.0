Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FCF606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 11:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOfMByRm
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkHQ40Qs8z2xfK;
	Tue, 08 Dec 2026 22:52:12 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1235"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796730731;
	cv=none; b=aO7c+i9yxtSE/Lg+dcLk+l+I0jAMBt6+skawOT8zLQYwuYivBM8CVHdjWndbk0NKnLjk5/po2cYLiurZadml+HFtfDUCtyWRnD0rYbxvCkUKTTYBEwjnjTr/BRCfUsuL4p0fn1lRsTUB5j07/dkPVlBkExitjCO8zbqX+dptMJi2z+0ZFAdsNvELZnEMdE10tjxhtMftI8Lag4jlFq5I9WPqrQm/gAQpxLjnJz6NBxi+XMnku62wjqEBeRfX/dwgUpNUk/2e8PVziRB1sJca8h7I1ddquhZbMH+vFhUAW7FeXMW36lp7B/COjn8MxKVjc0Zlp65qF3ERCx0wBcWeaw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796730731; c=relaxed/relaxed;
	bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
	h=From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References; b=mgxDp4ohL3tuCFZVaIo/nsPGD96/iCGwS3HOt20uCMPBsEXav/4x+zipOgVdd/JsgBrmyV7+ElfDdB/g1ck6qIam6V63X8xC785ktzVyQl+r4gmfqDDl8EDX0HcGoHyGSHwQZ0T2PM4jx6Q02nNlrTKQpER0DgQJ2ebh8tvELxsR4I8cnEpTkG81iiLJv/PKGwNIWuAoXSfUI3cq8OrtKzaDQh9QYx354eec3MV9B9bkCZRUMZ23Uo4Jpvh37bXB24WgkiikvyBiFDOkmQ7mHLvNRP8MYPeT4yTeeUsgEsLA3JfEhWLGYJ6R/KQWwt7LIH+423oShtBzNB3HWRk8DQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOfMByRm; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1235; helo=mail-dl1-x1235.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOfMByRm;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1235; helo=mail-dl1-x1235.google.com; envelope-from=ritesh.list@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1235.google.com (mail-dl1-x1235.google.com [IPv6:2607:f8b0:4864:20::1235])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkHQ315YQz2xLf
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 22:52:10 +1100 (AEDT)
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4980132c88.1
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 08 Dec 2026 03:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730728; x=1797335528; darn=lists.ozlabs.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
        b=pOfMByRm9+sj22Qqe6N2ySnMne78lDbjjFDDJnqybcyNMPHtneW2Gr/Y1Ovd49kZGL
         +Krsl/WimOop3MQ0HhyKPRez3Cd3DDmkP+aCeaTqf0IdPlGFWSx9i7W1i7gcWAZcMKIi
         1IvyXODjA8UrWuq2dWOoBfWwG+3n+P9bMXwnOqx7OFhYFzXP6b+jaLyYMOUlCPj0OKPD
         v5BucSUb8shKHJ+4M+HOXQnsXsBBou+DLWw/fpAyosSCqAOveCcH4NhtdIneN7w+Mb91
         NY7OUsGwH7ZNNFyPU71wgAaN8ivBf0JwOnwkN2KCp9iaoeS9PBirXJZI+8j1sQQV09Vk
         KRyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730728; x=1797335528;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
        b=r0ak90PlDarLNsa2UyWBho84e0+QDKALTel99L4dvIDcIyflneXfurX+T48uKXk1s2
         ND74h2Ky+zl0lT6t0AYjb2Vqt8ytLhhrtSIe5gX4MFBMeIxxA7sZrG4+i3hsC0IZm944
         09C7k/r9EnPTOArD/MqyEyzrCi6hCsBWDO0KppL57zoXkyOPCJxsjxYOm7nHEDjPD8QL
         wixWtxFRTzrWgdpW3bgISVFAbQgoP6i/niKEhtuXu88vT0PWIY0W3WoNWrYNGaubB+vi
         DaOMvTxCbO2jcfMMYeANgrKFBqETqaI45LXGP972UfxqWGOaP0aupU1En9tAyTFTOUs+
         Ix4g==
X-Gm-Message-State: APuU4Z+B8mUIrH3bznKDGSDcPQxRrdMSxxI+ZLtcUOrldSTgda/EDq/7
	kJqmeCKYysGX88TJi1nobvFWtNUypVNEaUzuzpHNpEgRkrLJEJiswrFa
X-Gm-Gg: AZFdTZf/q0zTiFmjZ9YBO6cb/NH1ibrISDGKXzaLz7cpbuLXUq4UKu8lzfMxQD+xoOx
	gQzI6Mrncn+08SGAcOpCS03Cbbz6ZSFhcElM9pKXNJ1KMXme6zrjpy/hscSPgg02LZU/aKLTN4/
	UoyAoSsNfWZ90Nq5u2A1kFj3X2b4hpeH7lhz4WHKKa5EMtoOCKoXPxvbVfX2VmX+2Wpxyd5I3Fl
	umN8cpO4s8YTMmNQEVUjL0lKeIJSphAX+MDLoc5960Tgo6USE324Jv9zQBOg0itqVxPW1fSoScg
	VE/cQtPULIyBImn38Yr2ATmFBATsXVA/aAT3+UDbxg75UwjDxI+p4ogNutaLNbyYqwWZHf9x3qn
	z9mAMZOoPc5DRO0i0be11ACSL9GqYAWsS/DXZKhJSQyQIlnHyGVaDzTlxacM2m5UEzw8FMIyPoN
	XguvkAfxT9/0GmZDAXUNV3HrQDcOGKctqKnWUKEeUGYxaiQN28HQXiDNkl9BahSHsvVSyQuGcLJ
	oyjpTsBHwE14CAX6Bb7LAr+I8g2zd1BBAfzrpvsuECzjgeOHOthMp3ZIR/AU1RAD4ana/iIWt2Z
	JAeNFnXeumaZYsp7V7+apiqM1Nw=
X-Received: by 2002:a05:7022:ea55:10b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b5ed0cb45emr5530205c88.11.1796730728236;
        Tue, 08 Dec 2026 03:52:08 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm44779157c88.6.2026.12.08.03.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:52:07 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure guests
In-Reply-To: <aw7bdETexi6sYIdb@gremlin>
Date: Tue, 08 Dec 2026 12:17:12 +0530
Message-ID: <ld60uv4f.ritesh.list@gmail.com>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com> <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com> <aw7bdETexi6sYIdb@gremlin>
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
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


Hi Lorenzo,

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
>> Pages of a secure guest are moved to device private memory with
>> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
>> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
>> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
>> them. It does the reverse if the H_SVM_INIT_START fails or when the
>> memslot is getting deleted.
>>
>> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
>> IIUC, ksm_disable() was introduced for this purpose itself in commit
>>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>>
>> Also, it seems there are other existing issues in current code.
>> For e.g. The current code can turn KSM on for the memory the VMM never
>> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
>> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
>> it's memory.
>>
>> Note: This was spotted and reported in one of the series which was
>> converting legacy vm_flags_t to vma_flags_t, showing concern around why
>> powerpc has to call into an mm internal functions. Besides, this is the
>> only remaining user of ksm_madvise(), outside of mm.
>>
>> Let's fix the existing issues and also address the reported concern.
>>
>> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
>> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
>> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>
> Thanks, PPC guys should take a look

I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
But yes, will get an Ack from Maddy on this.

I was thinking that these two patches should go via PPC tree, however, I
guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
upstream yet, which can cause a merge conflict with this patch.

I can wait till -rc1 release and then rebase this to be queued in
for -rc2.


> but I love us un-exporting ksm_madvise() lovely :) So:
>
> Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
>

Thanks for the review!

Sorry about the delay in responding - was on travel last week due to
other work priorities. Cleaning up the backlog of patch reviews this
week.

-ritesh


>> ---
>>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>>  mm/ksm.c                                    |  1 -
>>  4 files changed, 40 insertions(+), 57 deletions(-)
>>

