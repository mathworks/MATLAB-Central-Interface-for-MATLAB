classdef Discussion < Artifact
    properties(GetAccess=public, SetAccess = private)
        Channel (:,1) string;
        DiscussionType (1,1) string;
        ReplyCount (1,1) double;
        ViewCount (1,1) double;
        VoteCount (1,1) double;
    end

    methods
        function obj = Discussion(item)
            % Discussion contains information about an item in Discussions
            obj@Artifact(item);

            obj.Channel = string(item.channel);
            obj.DiscussionType = item.discussion_type;
            obj.ReplyCount = item.reply_count;
            obj.ViewCount = item.view_count;
            obj.VoteCount = item.vote_count;
        end
    end
end
